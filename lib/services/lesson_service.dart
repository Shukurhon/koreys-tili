import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lesson.dart';
import '../data/lessons_data.dart';

class LessonService {
  static final _lessonsCollection =
      FirebaseFirestore.instance.collection('lessons');

  static List<Lesson>? _cachedLessons;

  /// Barcha darslarni yuklash (hardcoded + Firestore)
  static Future<List<Lesson>> getAllLessons({bool forceRefresh = false}) async {
    if (_cachedLessons != null && !forceRefresh) return _cachedLessons!;

    final hardcoded = LessonsData.lessons;

    try {
      final snap = await _lessonsCollection
          .where('isPublished', isEqualTo: true)
          .orderBy('id')
          .get();

      final firestoreLessons = snap.docs
          .map((doc) => Lesson.fromMap(doc.data()))
          .where((lesson) => !hardcoded.any((h) => h.id == lesson.id))
          .toList();

      _cachedLessons = [...hardcoded, ...firestoreLessons];
      _cachedLessons!.sort((a, b) => a.id.compareTo(b.id));
      return _cachedLessons!;
    } catch (_) {
      _cachedLessons = hardcoded;
      return hardcoded;
    }
  }

  /// Jami darslar sonini olish (login ekran uchun)
  static Future<int> getTotalLessonCount() async {
    final lessons = await getAllLessons();
    return lessons.length;
  }

  /// Keshni tozalash (yangi dars qo'shilganda)
  static void clearCache() {
    _cachedLessons = null;
  }
}
