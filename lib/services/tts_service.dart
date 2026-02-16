import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/foundation.dart';

class TtsService {
  static final FlutterTts _tts = FlutterTts();
  static bool _initialized = false;
  static bool _isAvailable = false;

  static Future<void> _init() async {
    if (_initialized) return;
    _initialized = true;

    try {
      // Android uchun Google TTS engine
      final engines = await _tts.getEngines;
      if (engines is List && engines.any((e) => e.toString().contains('google'))) {
        await _tts.setEngine('com.google.android.tts');
      }

      // Mavjud tillarni tekshirish
      final languages = await _tts.getLanguages;
      final langList = List<String>.from(languages ?? []);

      // ko-KR yoki boshqa ko variantini topish
      bool found = false;
      for (final lang in langList) {
        if (lang.toLowerCase() == 'ko-kr' || lang.toLowerCase() == 'ko_kr') {
          await _tts.setLanguage(lang);
          found = true;
          break;
        }
      }
      if (!found) {
        for (final lang in langList) {
          if (lang.toLowerCase().startsWith('ko')) {
            await _tts.setLanguage(lang);
            found = true;
            break;
          }
        }
      }

      if (found) {
        await _tts.setSpeechRate(0.4);
        await _tts.setPitch(1.0);
        await _tts.setVolume(1.0);
        _isAvailable = true;
      } else {
        debugPrint('TTS: Korean language not available on this device');
      }
    } catch (e) {
      _isAvailable = false;
      debugPrint('TTS init error: $e');
    }
  }

  /// Ilovada ishga tushganda chaqiring — TTS tayyor turadi
  static Future<void> initialize() async {
    await _init();
  }

  static Future<void> speak(String text) async {
    await _init();
    if (!_isAvailable || text.trim().isEmpty) return;
    await _tts.stop();
    await _tts.speak(text);
  }

  static Future<void> stop() async {
    await _tts.stop();
  }
}
