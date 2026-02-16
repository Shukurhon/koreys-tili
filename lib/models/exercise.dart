enum ExerciseType {
  koreanToUzbek,
  uzbekToKorean,
  multipleChoice,
  matchPairs,
}

class Exercise {
  final ExerciseType type;
  final String question;
  final String correctAnswer;
  final List<String> options;
  final Map<String, String>? matchPairs;

  const Exercise({
    required this.type,
    required this.question,
    required this.correctAnswer,
    required this.options,
    this.matchPairs,
  });

  Map<String, dynamic> toMap() => {
        'type': type.name,
        'question': question,
        'correctAnswer': correctAnswer,
        'options': options,
      };

  factory Exercise.fromMap(Map<String, dynamic> map) {
    final typeStr = map['type'] ?? 'multipleChoice';
    final type = ExerciseType.values.firstWhere(
      (e) => e.name == typeStr,
      orElse: () => ExerciseType.multipleChoice,
    );
    return Exercise(
      type: type,
      question: map['question'] ?? '',
      correctAnswer: map['correctAnswer'] ?? '',
      options: List<String>.from(map['options'] ?? []),
    );
  }
}
