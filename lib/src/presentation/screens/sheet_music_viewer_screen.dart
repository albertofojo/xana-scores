import 'package:flutter/foundation.dart' show kIsWeb, compute;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../domain/entities/sheet_music.dart';
import '../../core/providers/providers.dart';
import '../../../utils/web_bridge.dart';

class SheetMusicViewerScreen extends ConsumerStatefulWidget {
  final SheetMusic sheetMusic;

  const SheetMusicViewerScreen({super.key, required this.sheetMusic});

  @override
  ConsumerState<SheetMusicViewerScreen> createState() => _SheetMusicViewerScreenState();
}

class _SheetMusicViewerScreenState extends ConsumerState<SheetMusicViewerScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _isPlaying = false;
  String? _musicXmlContent;
  String? _sf2Base64;
  double _playbackSpeed = 1.0;
  bool _isDarkMode = false;


  @override
  void initState() {
    super.initState();
    _controller = WebViewController();

    if (!kIsWeb) {
      _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      _controller.setBackgroundColor(const Color(0x00000000));
      _controller.addJavaScriptChannel(
        'FlutterBridge',
        onMessageReceived: (JavaScriptMessage message) {
          _handleJSMessage(message.message);
        },
      );
    } else {
      clearWebBridge();
      listenToWebMessages((message) {
        _handleJSMessage(message);
      });
    }

    _loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark != _isDarkMode) {
      setState(() {
        _isDarkMode = isDark;
      });
      _sendCommand(_isDarkMode ? 'setTheme:dark' : 'setTheme:light');
    }
  }

  Future<void> _loadData() async {
    final repo = ref.read(sheetMusicRepositoryProvider);

    // Load raw XML content and SF2 in parallel
    final results = await Future.wait([
      repo.getContent(widget.sheetMusic.musicxmlPath),
      repo.getSoundFont(),
    ]);

    results[0].fold(
      (l) => _showError('Error loading score: $l'),
      (r) async {
        // Sanitise XML in a background isolate → keeps main thread at 60 FPS
        final sanitized = await compute(_sanitizeXml, r);
        if (mounted) setState(() => _musicXmlContent = sanitized);
      },
    );

    results[1].fold(
      (l) => debugPrint('Error loading soundfont: $l'),
      (r) => setState(() => _sf2Base64 = r),
    );

    _initWebView();
  }

  /// Pure top-level function required by [compute] — runs in a separate isolate.
  /// Escapes single quotes and strips newlines so the XML is safe to embed in JS.
  static String _sanitizeXml(String raw) {
    return raw.replaceAll("'", "\\'").replaceAll('\n', '');
  }

  void _initWebView() {
    if (kIsWeb) {
      final theme = Theme.of(context).brightness == Brightness.dark ? 'dark' : 'light';
      final String assetUrl = '${Uri.base.origin}/assets/packages/picado_fusa/assets/web/index.html?theme=$theme';
      _controller.loadRequest(Uri.parse(assetUrl));
    } else {
      // On mobile, use the package prefix
      _controller.loadFlutterAsset('packages/picado_fusa/assets/web/index.html');
    }
  }

  void _handleJSMessage(String message) {
    if (!mounted) return;
    if (message == 'OSMD_READY') {
      _onOSMDReady();
      // Sincronizar tema ao estar listo
      _sendCommand(_isDarkMode ? 'setTheme:dark' : 'setTheme:light');
    } else if (message == 'PLAYBACK_FINISHED') {

      setState(() => _isPlaying = false);
    }
  }

  void _onOSMDReady() {
    if (_musicXmlContent != null) {
      _injectScore();
      _injectSoundFont();
    } else {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) _onOSMDReady();
      });
    }
  }

  void _injectScore() {
    if (!mounted || _musicXmlContent == null) return;
    setState(() => _isLoading = false);

    // XML is already sanitised (done in the compute() isolate at load time)
    final String sanitizedXml = _musicXmlContent!;

    if (kIsWeb) {
      setLocalScore(sanitizedXml);
    } else {
      _controller.runJavaScript("loadScore('$sanitizedXml')");
    }
  }

  void _injectSoundFont() {
    if (_sf2Base64 == null) return;
    if (kIsWeb) {
      setLocalSoundFont(_sf2Base64!);
    } else {
      _controller.runJavaScript("loadSoundFont('$_sf2Base64')");
    }
  }

  void _sendCommand(String command) {
    if (kIsWeb) {
      setCommand(command);
    } else {
      _controller.runJavaScript("handleCommand('$command')");
    }
  }

  void _updatePlaybackSpeed(double speed) {
    setState(() => _playbackSpeed = speed);
    _sendCommand('setSpeed:$speed');
  }



  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _isDarkMode ? const Color(0xFF0A0E14) : Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: _isDarkMode ? Colors.white : Colors.black),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.sheetMusic.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            Text(
              [
                widget.sheetMusic.authorName,
                widget.sheetMusic.genreName,
              ].whereType<String>().where((s) => s.isNotEmpty && s.toLowerCase() != 'unknown').join(' — '),
              style: TextStyle(
                fontSize: 12, 
                color: _isDarkMode ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
      body: Container(
        color: _isDarkMode ? const Color(0xFF0A0E14) : Colors.white,
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(child: WebViewWidget(controller: _controller)),
                _buildControls(),
              ],
            ),
            if (_isLoading)
              const Center(child: CircularProgressIndicator(color: Color(0xFF00D2FF))),
          ],
        ),
      ),
    );
  }


  Widget _buildControls() {
    final themeColor = _isDarkMode ? const Color(0xFF00D2FF) : const Color(0xFF007BFF);
    final bgColor = _isDarkMode ? const Color(0xFF252D37) : Colors.white;
    final textColor = _isDarkMode ? Colors.white70 : Colors.black87;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      height: 64,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: _isDarkMode ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
          width: 0.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ControlAction(
            icon: Icons.zoom_out_rounded,
            label: 'Reducir',
            color: themeColor,
            isDark: _isDarkMode,
            size: 24,
            onTap: () => _sendCommand('zoomOut'),
          ),
          _ControlAction(
            icon: Icons.zoom_in_rounded,
            label: 'Aumentar',
            color: themeColor,
            isDark: _isDarkMode,
            size: 24,
            onTap: () => _sendCommand('zoomIn'),
          ),
          VerticalDivider(
            width: 1, 
            indent: 16, 
            endIndent: 16,
            color: _isDarkMode ? Colors.white12 : Colors.black12,
          ),
          _ControlAction(
            icon: _isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
            label: _isPlaying ? 'Pausa' : 'Tocar',
            color: themeColor,
            isDark: _isDarkMode,
            size: 40,
            onTap: () {
              if (_isPlaying) {
                _sendCommand('pause');
              } else {
                _sendCommand('play');
              }
              setState(() => _isPlaying = !_isPlaying);
            },
          ),
          _ControlAction(
            icon: Icons.replay_circle_filled_rounded,
            label: 'Reiniciar',
            color: themeColor.withOpacity(0.8),
            isDark: _isDarkMode,
            size: 32,
            onTap: () {
              _sendCommand('stop');
              setState(() => _isPlaying = false);
            },
          ),
          VerticalDivider(
            width: 1, 
            indent: 16, 
            endIndent: 16,
            color: _isDarkMode ? Colors.white12 : Colors.black12,
          ),
          PopupMenuButton<double>(
            initialValue: _playbackSpeed,
            offset: const Offset(0, -260),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.speed_rounded, color: themeColor, size: 24),
                  const SizedBox(width: 4),
                  Text(
                    '${_playbackSpeed.toStringAsFixed(1)}x',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            onSelected: _updatePlaybackSpeed,
            itemBuilder: (context) => [0.5, 0.75, 1.0, 1.25, 1.5, 2.0]
                .map((speed) => PopupMenuItem(
                      value: speed,
                      child: Text('${speed}x', style: TextStyle(color: _isDarkMode ? Colors.white : Colors.black)),
                    ))
                .toList(),
            color: _isDarkMode ? const Color(0xFF252D37) : Colors.white,
          ),
        ],
      ),
    );
  }
}

class _ControlAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final double size;
  final bool isDark;

  const _ControlAction({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
    required this.isDark,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(icon, color: color, size: size),
      ),
    );
  }
}
