import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static const _lastSeenKey = 'last_seen_notification_time';

  static Future<void> initialize() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    await _messaging.subscribeToTopic('all_users');
    await _messaging.subscribeToTopic('updates');
  }

  static void setupForegroundHandler(BuildContext context) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification == null) return;
      if (!context.mounted) return;

      final data = message.data;
      final isUpdate = data['type'] == 'app_update';

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              Icon(
                isUpdate ? Icons.system_update : Icons.notifications,
                color: isUpdate ? Colors.orange : Colors.blue,
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(notification.title ?? 'Bildirishnoma')),
            ],
          ),
          content: Text(notification.body ?? ''),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Yopish'),
            ),
            if (isUpdate && data['store_url'] != null)
              ElevatedButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _openStore(data['store_url']);
                },
                child: const Text('Yangilash'),
              ),
          ],
        ),
      );
    });
  }

  static void setupBackgroundHandler() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final data = message.data;
      if (data['type'] == 'app_update' && data['store_url'] != null) {
        _openStore(data['store_url']);
      }
    });
  }

  static Future<void> _openStore(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  /// Firestore dagi yangi bildirishnomalarni tekshirish va dialog ko'rsatish
  static Future<void> checkFirestoreNotifications(BuildContext context) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastSeenMs = prefs.getInt(_lastSeenKey) ?? 0;
      final lastSeenTime = Timestamp.fromMillisecondsSinceEpoch(lastSeenMs);

      // Oxirgi ko'rilgan vaqtdan keyingi bildirishnomalarni olish
      final snap = await FirebaseFirestore.instance
          .collection('notifications')
          .where('createdAt', isGreaterThan: lastSeenTime)
          .orderBy('createdAt', descending: true)
          .limit(5)
          .get();

      if (snap.docs.isEmpty) return;

      // Eng yangi bildirishnoma vaqtini saqlash
      final newestTimestamp = snap.docs.first.data()['createdAt'] as Timestamp?;
      if (newestTimestamp != null) {
        await prefs.setInt(_lastSeenKey, newestTimestamp.millisecondsSinceEpoch);
      }

      for (final doc in snap.docs) {
        final data = doc.data();
        final isUpdate = data['type'] == 'app_update';

        if (!context.mounted) return;

        await showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                Icon(
                  isUpdate ? Icons.system_update : Icons.notifications,
                  color: isUpdate ? Colors.orange : Colors.blue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    data['title'] ?? 'Bildirishnoma',
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
              ],
            ),
            content: Text(
              data['body'] ?? '',
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
              if (isUpdate && data['storeUrl'] != null)
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _openStore(data['storeUrl']);
                  },
                  child: const Text('Yangilash'),
                ),
            ],
          ),
        );
      }
    } catch (_) {}
  }
}
