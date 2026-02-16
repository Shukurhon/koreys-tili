import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_progress.dart';
import 'auth_service.dart';
import 'firestore_service.dart';

class ProgressService {
  static const _keyXP = 'total_xp';
  static const _keyStreak = 'streak';
  static const _keyHearts = 'hearts';
  static const _keyCompleted = 'completed_lessons';
  static const _keyLastActive = 'last_active_date';

  /// Agar foydalanuvchi bloklangan bo'lsa, BannedException tashlaydi
  static Future<UserProgress> loadProgress() async {
    final user = AuthService.currentUser;

    // Agar login qilgan bo'lsa, Firestore dan yuklash
    if (user != null) {
      final cloudProgress = await FirestoreService.loadProgress(user.uid);
      if (cloudProgress != null) {
        cloudProgress.uid = user.uid;
        cloudProgress.displayName = user.displayName ?? '';
        cloudProgress.photoUrl = user.photoURL ?? '';
        cloudProgress.email = user.email ?? '';
        _checkAndUpdateStreak(cloudProgress);
        await _saveLocal(cloudProgress);
        await FirestoreService.saveProgress(cloudProgress);
        return cloudProgress;
      }
    }

    // Lokal dan yuklash
    final prefs = await SharedPreferences.getInstance();
    final completedStr = prefs.getStringList(_keyCompleted) ?? [];

    final progress = UserProgress(
      uid: user?.uid ?? '',
      displayName: user?.displayName ?? '',
      photoUrl: user?.photoURL ?? '',
      email: user?.email ?? '',
      totalXP: prefs.getInt(_keyXP) ?? 0,
      streak: prefs.getInt(_keyStreak) ?? 0,
      hearts: prefs.getInt(_keyHearts) ?? 5,
      completedLessons: completedStr.map((e) => int.parse(e)).toList(),
      lastActiveDate: prefs.getString(_keyLastActive) ?? '',
    );

    _checkAndUpdateStreak(progress);
    await saveProgress(progress);

    return progress;
  }

  static Future<void> saveProgress(UserProgress progress) async {
    await _saveLocal(progress);
    if (progress.uid.isNotEmpty) {
      await FirestoreService.saveProgress(progress);
    }
  }

  static Future<void> _saveLocal(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyXP, progress.totalXP);
    await prefs.setInt(_keyStreak, progress.streak);
    await prefs.setInt(_keyHearts, progress.hearts);
    await prefs.setStringList(
      _keyCompleted,
      progress.completedLessons.map((e) => e.toString()).toList(),
    );
    await prefs.setString(_keyLastActive, progress.lastActiveDate);
  }

  static void _checkAndUpdateStreak(UserProgress progress) {
    final today = _todayString();
    final lastActive = progress.lastActiveDate;

    if (lastActive.isEmpty) {
      progress.streak = 0;
      progress.hearts = 5;
      return;
    }

    final lastDate = DateTime.tryParse(lastActive);
    final todayDate = DateTime.tryParse(today);

    if (lastDate == null || todayDate == null) return;

    final diff = todayDate.difference(lastDate).inDays;

    if (diff > 1) {
      progress.streak = 0;
    }

    if (diff >= 1) {
      progress.hearts = 5;
    }
  }

  static Future<void> addXP(UserProgress progress, int xp) async {
    progress.totalXP += xp;
    progress.lastActiveDate = _todayString();
    await saveProgress(progress);
  }

  static Future<void> completeLesson(
      UserProgress progress, int lessonId) async {
    if (!progress.completedLessons.contains(lessonId)) {
      progress.completedLessons.add(lessonId);
    }

    final today = _todayString();
    if (progress.lastActiveDate != today) {
      final lastDate = DateTime.tryParse(progress.lastActiveDate);
      final todayDate = DateTime.tryParse(today);

      if (lastDate != null && todayDate != null) {
        final diff = todayDate.difference(lastDate).inDays;
        if (diff == 1) {
          progress.streak++;
        } else if (diff > 1) {
          progress.streak = 1;
        }
      } else {
        progress.streak = 1;
      }
    }

    progress.lastActiveDate = today;
    progress.totalXP += 50;
    await saveProgress(progress);
  }

  static Future<void> loseHeart(UserProgress progress) async {
    if (progress.hearts > 0) {
      progress.hearts--;
      await saveProgress(progress);
    }
  }

  /// Chiqishda lokal ma'lumotlarni tozalash
  static Future<void> clearLocal() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyXP);
    await prefs.remove(_keyStreak);
    await prefs.remove(_keyHearts);
    await prefs.remove(_keyCompleted);
    await prefs.remove(_keyLastActive);
  }

  static String _todayString() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
}
