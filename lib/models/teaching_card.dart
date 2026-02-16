class TeachingCard {
  final String title;
  final String korean;
  final String uzbek;
  final String? romanization;
  final String? explanation;

  const TeachingCard({
    required this.title,
    required this.korean,
    required this.uzbek,
    this.romanization,
    this.explanation,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'korean': korean,
        'uzbek': uzbek,
        'romanization': romanization,
        'explanation': explanation,
      };

  factory TeachingCard.fromMap(Map<String, dynamic> map) => TeachingCard(
        title: map['title'] ?? '',
        korean: map['korean'] ?? '',
        uzbek: map['uzbek'] ?? '',
        romanization: map['romanization'],
        explanation: map['explanation'],
      );
}
