import 'dart:async';

import 'package:speech_to_text/speech_to_text.dart';

class SpeechService {
  final SpeechToText _speech = SpeechToText();

  Future<bool> initialize() async {
    return _speech.initialize();
  }

  Future<String> listenOnce() async {
    final ready = await initialize();
    if (!ready) {
      throw StateError('Speech service not ready');
    }
    final completer = Completer<String>();
    await _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          _speech.stop();
          completer.complete(result.recognizedWords);
        }
      },
    );
    return completer.future;
  }

  Future<void> stop() => _speech.stop();
}
