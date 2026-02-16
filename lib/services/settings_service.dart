import 'package:cloud_firestore/cloud_firestore.dart';

class SettingsService {
  static final _settings = FirebaseFirestore.instance.collection('settings');

  static String? _telegramUrl;
  static String? _youtubeUrl;
  static String? _playStoreUrl;

  static Future<void> loadChannelUrls() async {
    try {
      final snap = await _settings.doc('channels').get();
      if (snap.exists) {
        final data = snap.data();
        if (data != null) {
          _telegramUrl = data['telegramUrl'] as String?;
          _youtubeUrl = data['youtubeUrl'] as String?;
        }
      }
    } catch (_) {}
  }

  static Future<void> loadPlayStoreUrl() async {
    try {
      final snap = await _settings.doc('playstore').get();
      if (snap.exists) {
        final data = snap.data();
        if (data != null) {
          _playStoreUrl = data['playStoreUrl'] as String?;
        }
      }
    } catch (_) {}
  }

  static String get telegramUrl => _telegramUrl ?? '';
  static String get youtubeUrl => _youtubeUrl ?? '';
  static String get playStoreUrl => _playStoreUrl ?? '';
}
