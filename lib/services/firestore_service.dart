import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_progress.dart';

class FirestoreService {
  static final _firestore = FirebaseFirestore.instance;
  static final _usersCollection = _firestore.collection('users');

  static Future<void> saveProgress(UserProgress progress) async {
    if (progress.uid.isEmpty) return;
    await _usersCollection.doc(progress.uid).set(
          progress.toMap(),
          SetOptions(merge: true),
        );
  }

  static Future<UserProgress?> loadProgress(String uid) async {
    final doc = await _usersCollection.doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserProgress.fromMap(doc.data()!);
  }

  static Future<List<UserProgress>> getLeaderboard({int limit = 50}) async {
    final snapshot = await _usersCollection
        .orderBy('totalXP', descending: true)
        .limit(limit)
        .get();

    return snapshot.docs
        .map((doc) => UserProgress.fromMap(doc.data()))
        .toList();
  }

  static Future<int> getUserRank(String uid) async {
    final userDoc = await _usersCollection.doc(uid).get();
    if (!userDoc.exists) return 0;

    final userXP = userDoc.data()?['totalXP'] ?? 0;
    final higherCount = await _usersCollection
        .where('totalXP', isGreaterThan: userXP)
        .count()
        .get();

    return (higherCount.count ?? 0) + 1;
  }

  // ==================== ADMIN METHODS ====================

  static Future<List<UserProgress>> getAllUsers({int limit = 100}) async {
    final snapshot = await _usersCollection
        .orderBy('displayName')
        .limit(limit)
        .get();
    return snapshot.docs
        .map((doc) => UserProgress.fromMap(doc.data()))
        .toList();
  }

  static Future<void> updateUserFields(
      String uid, Map<String, dynamic> fields) async {
    await _usersCollection.doc(uid).update(fields);
  }

  static Future<void> deleteUser(String uid) async {
    await _usersCollection.doc(uid).delete();
  }

  static Future<int> getTotalUserCount() async {
    final count = await _usersCollection.count().get();
    return count.count ?? 0;
  }

  static Future<int> getActiveToday() async {
    final now = DateTime.now();
    final today =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final count = await _usersCollection
        .where('lastActiveDate', isEqualTo: today)
        .count()
        .get();
    return count.count ?? 0;
  }

  /// Nickname band emasligini tekshirish
  static Future<bool> isNicknameAvailable(String nickname) async {
    final snap = await _usersCollection
        .where('nickname', isEqualTo: nickname)
        .limit(1)
        .get();
    return snap.docs.isEmpty;
  }

  /// Nickname o'rnatish (bir martalik)
  static Future<bool> setNickname(String uid, String nickname) async {
    // Avval mavjudligini tekshirish
    final available = await isNicknameAvailable(nickname);
    if (!available) return false;

    await _usersCollection.doc(uid).update({
      'nickname': nickname,
      'nicknameSet': true,
    });
    return true;
  }
}
