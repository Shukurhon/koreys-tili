import 'package:flutter/material.dart';
import 'exercise.dart';
import 'teaching_card.dart';

class Lesson {
  final int id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<TeachingCard> teachingCards;
  final List<Exercise> exercises;

  const Lesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.teachingCards,
    required this.exercises,
  });

  static const _iconMap = <String, IconData>{
    'school': Icons.school,
    'volume_up': Icons.volume_up,
    'text_fields': Icons.text_fields,
    'waving_hand': Icons.waving_hand,
    'pin': Icons.pin,
    'family_restroom': Icons.family_restroom,
    'restaurant': Icons.restaurant,
    'pets': Icons.pets,
    'directions_bus': Icons.directions_bus,
    'work': Icons.work,
    'shopping_cart': Icons.shopping_cart,
    'wb_sunny': Icons.wb_sunny,
    'schedule': Icons.schedule,
    'place': Icons.place,
    'flight': Icons.flight,
    'chat': Icons.chat,
    'spa': Icons.spa,
    'local_hospital': Icons.local_hospital,
    'sports_esports': Icons.sports_esports,
    'music_note': Icons.music_note,
    'color_lens': Icons.color_lens,
    'home': Icons.home,
    'star': Icons.star,
    'emoji_emotions': Icons.emoji_emotions,
    'translate': Icons.translate,
    'book': Icons.book,
    'abc': Icons.abc,
    'fitness_center': Icons.fitness_center,
    'local_florist': Icons.local_florist,
    'cake': Icons.cake,
  };

  factory Lesson.fromMap(Map<String, dynamic> map) {
    final iconName = map['icon'] ?? 'school';
    return Lesson(
      id: map['id'] ?? 0,
      title: map['title'] ?? '',
      subtitle: map['subtitle'] ?? '',
      icon: _iconMap[iconName] ?? Icons.school,
      teachingCards: (map['teachingCards'] as List<dynamic>?)
              ?.map((e) => TeachingCard.fromMap(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
      exercises: (map['exercises'] as List<dynamic>?)
              ?.map((e) => Exercise.fromMap(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
    final iconEntry = _iconMap.entries.firstWhere(
      (e) => e.value == icon,
      orElse: () => const MapEntry('school', Icons.school),
    );
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'icon': iconEntry.key,
      'teachingCards': teachingCards.map((e) => e.toMap()).toList(),
      'exercises': exercises.map((e) => e.toMap()).toList(),
    };
  }
}
