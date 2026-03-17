import 'dart:js_interop';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:web/web.dart' as web;

void setLocalScore(String xml) {
  try {
    web.window.localStorage.setItem('score_to_load', xml);
  } catch (e) {
    // Evitamos erros se o modo incógnito bloquea o localStorage
    debugPrint('Erro ao gardar en localStorage: $e');
  }
}

void setCommand(String command) {
  try {
    web.window.localStorage.setItem('osmd_command', command);
  } catch (e) {
    debugPrint('Erro ao enviar comando: $e');
  }
}
void setLocalSoundFont(String base64) {
  try {
    web.window.localStorage.setItem('sf2_to_load', base64);
  } catch (e) {
    debugPrint('Erro ao gardar SF2 en localStorage: $e');
  }
}
void clearWebBridge() {
  try {
    web.window.localStorage.removeItem('score_to_load');
    web.window.localStorage.removeItem('osmd_command');
    web.window.localStorage.removeItem('sf2_to_load');
  } catch (e) {
    debugPrint('Erro ao limpar bridge: $e');
  }
}
void listenToWebMessages(void Function(String) onMessage) {
  web.window.addEventListener('message', (web.MessageEvent event) {
    final data = event.data;
    if (data.isA<JSString>()) {
      onMessage((data as JSString).toDart);
    }
  }.toJS);
}
