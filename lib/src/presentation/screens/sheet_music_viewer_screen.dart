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
      listenToWebMessages((message) {
        _handleJSMessage(message);
      });
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) _onOSMDReady();
      });
    }

    _loadData();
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
      final String assetUrl = '${Uri.base.origin}/assets/web/index.html';
      _controller.loadRequest(Uri.parse(assetUrl));
    } else {
      _controller.loadFlutterAsset('assets/web/index.html');
    }
  }

  void _handleJSMessage(String message) {
    if (!mounted) return;
    if (message == 'OSMD_READY') {
      _onOSMDReady();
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
    if (kIsWeb) {
      setCommand('speed:$speed');
    } else {
      _controller.runJavaScript("handleCommand('speed:$speed')");
    }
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
      backgroundColor: const Color(0xFF0A0E14),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.sheetMusic.title, style: const TextStyle(fontSize: 16)),
            Text(
              '${widget.sheetMusic.authorName ?? "Unknown"} • ${widget.sheetMusic.genreName ?? "Trad"}',
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: Stack(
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
    );
  }

  Widget _buildControls() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        border: const Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: const Icon(Icons.zoom_out, color: Color(0xFF00D2FF)),
            onPressed: () => _sendCommand('zoomOut'),
          ),
          IconButton(
            icon: const Icon(Icons.center_focus_strong, color: Color(0xFF00D2FF)),
            onPressed: () => _sendCommand('resetZoom'),
          ),
          IconButton(
            icon: const Icon(Icons.zoom_in, color: Color(0xFF00D2FF)),
            onPressed: () => _sendCommand('zoomIn'),
          ),
          const VerticalDivider(),
          IconButton(
            icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: const Color(0xFF00D2FF), size: 32),
            onPressed: () {
              if (_isPlaying) {
                _sendCommand('pause');
              } else {
                _sendCommand('play');
              }
              setState(() => _isPlaying = !_isPlaying);
            },
          ),
          IconButton(
            icon: const Icon(Icons.stop, color: Colors.redAccent),
            onPressed: () {
              _sendCommand('stop');
              setState(() => _isPlaying = false);
            },
          ),
          const VerticalDivider(),
          PopupMenuButton<double>(
            initialValue: _playbackSpeed,
            icon: const Icon(Icons.speed, color: Color(0xFF00D2FF)),
            onSelected: _updatePlaybackSpeed,
            itemBuilder: (context) => [
              0.5, 0.75, 1.0, 1.25, 1.5, 2.0
            ].map((speed) => PopupMenuItem(
              value: speed,
              child: Text('${speed}x', style: const TextStyle(color: Colors.white)),
            )).toList(),
            color: const Color(0xFF161B22),
          ),
        ],
      ),
    );
  }
}
