import 'dart:io';
import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:dio/dio.dart';
import 'package:share_plus/share_plus.dart';

import '../../models/song.dart';
import '../../services/sheet_music_service.dart';
import '../../utils/web_bridge.dart';
import '../../utils/theme_notifier.dart';
import '../theme/colors.dart';

class ScoreViewerScreen extends StatefulWidget {
  final Song song;

  const ScoreViewerScreen({super.key, required this.song});

  @override
  State<ScoreViewerScreen> createState() => _ScoreViewerScreenState();
}

class _ScoreViewerScreenState extends State<ScoreViewerScreen> {
  late final WebViewController _controller;
  final SheetMusicService _sheetMusicService = SheetMusicService();
  bool _isLoading = true;
  bool _isPlaying = false;
  String? _musicXmlContent;
  String? _sf2Base64;
  double _playbackSpeed = 1.0;
  bool _isDownloading = false;
  double _downloadProgress = 0;
  Brightness? _lastBrightness;

  @override
  void initState() {
    super.initState();
    // Calculamos o brillo efectivo sen usar Theme.of(context) para evitar erros en initState
    final mode = themeNotifier.value;
    final isDarkInitial = mode == ThemeMode.dark || 
      (mode == ThemeMode.system && WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark);
    _lastBrightness = isDarkInitial ? Brightness.dark : Brightness.light;
    
    // Configuración do controlador do WebView
    _controller = WebViewController();

    // No Web, o modo JS xa está habilitado por defecto e setJavaScriptMode lánza erro
    if (!kIsWeb) {
      _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      _controller.setBackgroundColor(const Color(0x00000000));
    }

    // A canle de Javascript tamén pode ter limitacións no Web dependendo da versión
    if (!kIsWeb) {
      _controller.addJavaScriptChannel(
        'FlutterBridge',
        onMessageReceived: (JavaScriptMessage message) {
          debugPrint('Mensaxe de JS: ${message.message}');
          _handleJSMessage(message.message);
        },
      );
    } else {
      // No entorno Web, usamos a ponte específica para escoitar postMessage
      listenToWebMessages((message) {
        debugPrint('Mensaxe de JS (Web): $message');
        _handleJSMessage(message);
      });

      // No Web, usamos un delay para asegurar que o iframe cargou antes de inxectar
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) {
          _onOSMDReady();
        }
      });
    }

    if (!kIsWeb) {
      _controller.setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            debugPrint('Páxina cargada: $url');
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('Erro no WebView: ${error.description}');
          },
        ),
      );
    }

    // Carga inicial do asset
    if (kIsWeb) {
      final mode = themeNotifier.value;
      final isDark = mode == ThemeMode.dark || 
        (mode == ThemeMode.system && WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark);
      final themeParam = isDark ? 'dark' : 'light';
      final String assetUrl = '${Uri.base.origin}/assets/web/index.html?theme=$themeParam';
      _controller.loadRequest(Uri.parse(assetUrl));
    } else {
      _controller.loadFlutterAsset('assets/web/index.html');
    }

    // Empezamos a descarga do XML e o audio en paralelo
    _downloadMusicXML();
    _loadAudioEngine();
  }

  Future<void> _downloadMusicXML() async {
    if (widget.song.musicxmlPath == null) {
      _showError('Esta canción non ten partitura asociada.');
      return;
    }

    try {
      final content = await _sheetMusicService.fetchMusicXML(widget.song.musicxmlPath!);
      if (mounted) {
        setState(() {
          _musicXmlContent = content;
        });
      }
    } catch (e) {
      _showError('Non se puido descargar a partitura: $e');
    }
  }

  void _handleJSMessage(String message) {
    if (!mounted) return;
    if (message == 'OSMD_READY') {
      _onOSMDReady();
    } else if (message == 'PLAYBACK_FINISHED') {
      setState(() {
        _isPlaying = false;
      });
    }
  }

  void _onOSMDReady() {
    if (_musicXmlContent != null) {
      _injectScore();
      _injectSoundFont();
      // Xa non enviamos o tema aquí, confíase na URL inicial e en didChangeDependencies
    } else {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) _onOSMDReady();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentBrightness = Theme.of(context).brightness;
    if (_lastBrightness != currentBrightness) {
      _lastBrightness = currentBrightness;
      _sendCommand(currentBrightness == Brightness.dark ? 'setTheme:dark' : 'setTheme:light');
    }
  }

  void _injectScore() {
    if (!mounted || _musicXmlContent == null) return;

    setState(() {
      _isLoading = false;
    });

    final String sanitizedXml = _musicXmlContent!.replaceAll("'", "\\'").replaceAll("\n", "");

    if (kIsWeb) {
      // No Web, usamos localStorage como "ponte" alternativa xa que runJavaScript 
      // non está implementado en webview_flutter_web v4/v0.2
      setLocalScore(sanitizedXml);
    } else {
      try {
        _controller.runJavaScript("loadScore('$sanitizedXml')");
      } catch (e) {
        debugPrint('Erro executando JS no móbil: $e');
      }
    }
  }

  void _sendCommand(String command) {
    if (kIsWeb) {
      setCommand(command);
    } else {
      try {
        _controller.runJavaScript("handleCommand('$command')");
      } catch (e) {
        debugPrint('Erro enviando comando JS: $e');
      }
    }
  }

  Future<void> _loadAudioEngine() async {
    final sf2 = await _sheetMusicService.fetchSoundFont();
    if (mounted && sf2 != null) {
      setState(() {
        _sf2Base64 = sf2;
      });
      debugPrint('SoundFont listo (caché/asset)');
    }
  }



  void _injectSoundFont() {
    if (_sf2Base64 == null) return;

    if (kIsWeb) {
      setLocalSoundFont(_sf2Base64!);
    } else {
      try {
        _controller.runJavaScript("loadSoundFont('$_sf2Base64')");
      } catch (e) {
        debugPrint('Erro inxectando SF2 no móbil: $e');
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> _downloadPDF() async {
    if (widget.song.pdfPath == null) {
      _showError('Esta canción non ten un PDF de alta calidade asociado.');
      return;
    }

    if (kIsWeb) {
      // No Web non podemos descargar a ficheiro local arbitrario facilmente sen diálogo
      _showError('A descarga directa non está dispoñible en Web aínda.');
      return;
    }

    // Xestión de permisos (Android 13+ non necesita Storage, pero para versións antigas si)
    if (Platform.isAndroid || Platform.isIOS) {
       final status = await Permission.storage.request();
       if (!status.isGranted && !Platform.isIOS) { // iOS adoita manexalo transparente co picker
         _showError('Precísanse permisos de almacenamento para gardar o PDF.');
         return;
       }
    }

    setState(() {
      _isDownloading = true;
      _downloadProgress = 0;
    });

    try {
      final url = _sheetMusicService.getPublicUrl(widget.song.pdfPath!);
      final dio = Dio();
      
      final dir = await getApplicationDocumentsDirectory();
      // Limpamos o nome do ficheiro de caracteres extraños
      final safeTitle = widget.song.title.replaceAll(RegExp(r'[^\w\s-]'), '');
      final savePath = '${dir.path}/$safeTitle.pdf';

      await dio.download(
        url, 
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              _downloadProgress = received / total;
            });
          }
        },
      );

      if (mounted) {
        setState(() {
          _isDownloading = false;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('PDF descargado en: $savePath'),
            backgroundColor: PensaColors.smartBlue,
            action: SnackBarAction(
              label: 'COMPARTIR',
              textColor: Colors.white,
              onPressed: () {
                SharePlus.instance.share(ShareParams(files: [XFile(savePath)], text: 'Partitura de ${widget.song.title}'));
              },
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint('Erro descargando PDF: $e');
      _showError('Erro na descarga: $e');
    } finally {
      if (mounted) {
        setState(() => _isDownloading = false);
      }
    }
  }

  @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      final isDark = theme.brightness == Brightness.dark;

      return Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.song.title, style: const TextStyle(fontSize: 16)),
              Text(
                '${widget.song.author?.name ?? "Autor Descoñecido"} · ${widget.song.genre?.name ?? "Tradicional"}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isDark ? Colors.white70 : Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          actions: [
            ValueListenableBuilder<ThemeMode>(
              valueListenable: themeNotifier,
              builder: (context, mode, _) {
                final isDark = mode == ThemeMode.dark || 
                  (mode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);
                return IconButton(
                  icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                  },
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Recargar Motor',
              onPressed: () {
                setState(() => _isLoading = true);
                if (kIsWeb) {
                  final String assetUrl = '${Uri.base.origin}/assets/web/index.html';
                  _controller.loadRequest(Uri.parse(assetUrl));
                } else {
                  _controller.reload();
                }
                _onOSMDReady();
              },
            ),
            if (widget.song.pdfPath != null)
              IconButton(
                icon: _isDownloading 
                  ? const SizedBox(
                      width: 24, 
                      height: 24, 
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
                    )
                  : const Icon(Icons.picture_as_pdf),
                tooltip: 'Descargar PDF',
                onPressed: _isDownloading ? null : _downloadPDF,
              ),
          ],
        ),
        body: Stack(
          children: [
            Column(
              children: [
                // Área do Visor
                Expanded(
                  child: WebViewWidget(controller: _controller),
                ),
                // Área de Controis (Altura fixa máis discreta)
                Container(
                  height: 90,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.black.withValues(alpha: 0.4) : Colors.white.withValues(alpha: 0.4),
                    border: Border(
                      top: BorderSide(
                        color: isDark ? Colors.white10 : Colors.black12,
                      ),
                    ),
                  ),
                  child: ClipRRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: EdgeInsets.zero,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_isDownloading)
                              LinearProgressIndicator(
                                value: _downloadProgress,
                                backgroundColor: Colors.transparent,
                                valueColor: AlwaysStoppedAnimation<Color>(PensaColors.softCyan.withValues(alpha: 0.8)),
                                minHeight: 2,
                              ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  _buildControlButton(
                                    icon: Icons.zoom_out,
                                    label: 'Zoom -',
                                    onPressed: () {
                                      HapticFeedback.selectionClick();
                                      _sendCommand('zoomOut');
                                    },
                                  ),
                                  _buildControlButton(
                                    icon: Icons.center_focus_strong,
                                    label: 'Reset',
                                    onPressed: () {
                                      HapticFeedback.mediumImpact();
                                      _sendCommand('resetZoom');
                                    },
                                  ),
                                  _buildControlButton(
                                    icon: Icons.zoom_in,
                                    label: 'Zoom +',
                                    onPressed: () {
                                      HapticFeedback.selectionClick();
                                      _sendCommand('zoomIn');
                                    },
                                  ),
                                  const VerticalDivider(indent: 20, endIndent: 20),
                                  _buildControlButton(
                                    icon: Icons.stop,
                                    label: 'Stop',
                                    onPressed: () {
                                      HapticFeedback.heavyImpact();
                                      _sendCommand('stop');
                                      setState(() => _isPlaying = false);
                                    },
                                  ),
                                  _buildControlButton(
                                    icon: _isPlaying ? Icons.pause : Icons.play_arrow,
                                    label: _isPlaying ? 'Pausa' : 'Play',
                                    isPrimary: true,
                                    onPressed: () {
                                      HapticFeedback.mediumImpact();
                                      if (_isPlaying) {
                                        _sendCommand('pause');
                                      } else {
                                        _sendCommand('play');
                                      }
                                      setState(() => _isPlaying = !_isPlaying);
                                    },
                                  ),
                                  const VerticalDivider(indent: 20, endIndent: 20),
                                  _buildSpeedSelector(),
                                  const VerticalDivider(indent: 20, endIndent: 20),
                                  _buildControlButton(
                                    icon: Icons.arrow_back_ios_new,
                                    label: 'Ant.',
                                    onPressed: () {
                                      HapticFeedback.lightImpact();
                                      _sendCommand('prevPage');
                                    },
                                  ),
                                  _buildControlButton(
                                    icon: Icons.arrow_forward_ios,
                                    label: 'Seg.',
                                    onPressed: () {
                                      HapticFeedback.lightImpact();
                                      _sendCommand('nextPage');
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_isLoading)
              Container(
                color: theme.scaffoldBackgroundColor.withValues(alpha: 0.8),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(color: PensaColors.smartBlue),
                      SizedBox(height: 20),
                      Text('Iniciando Motor OSMD...'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      );
    }

    Widget _buildControlButton({
      required IconData icon,
      required String label,
      required VoidCallback onPressed,
      bool isPrimary = false,
    }) {
      return TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 150),
        tween: Tween(begin: 1.0, end: 1.0),
        builder: (context, value, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onPressed,
                  borderRadius: BorderRadius.circular(30),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isPrimary 
                        ? PensaColors.smartBlue.withValues(alpha: 0.2)
                        : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon, 
                      size: isPrimary ? 36 : 28,
                      color: PensaColors.smartBlue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10, 
                  fontWeight: isPrimary ? FontWeight.bold : FontWeight.normal,
                  color: PensaColors.smartBlue,
                ),
              ),
            ],
          );
        },
      );
    }

    Widget _buildSpeedSelector() {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopupMenuButton<double>(
            initialValue: _playbackSpeed,
            icon: const Icon(Icons.speed, color: PensaColors.smartBlue, size: 28),
            onSelected: (double speed) {
              setState(() {
                _playbackSpeed = speed;
              });
              _sendCommand('setSpeed:$speed');
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 0.5, child: Text('0.5x (Lento)')),
              const PopupMenuItem(value: 0.75, child: Text('0.75x')),
              const PopupMenuItem(value: 1.0, child: Text('1.0x (Normal)')),
              const PopupMenuItem(value: 1.25, child: Text('1.25x')),
              const PopupMenuItem(value: 1.5, child: Text('1.5x (Rápido)')),
              const PopupMenuItem(value: 2.0, child: Text('2.0x (Presto)')),
            ],
          ),
          Text(
            '${_playbackSpeed}x',
            style: const TextStyle(fontSize: 10, color: PensaColors.smartBlue),
          ),
        ],
      );
    }
}
