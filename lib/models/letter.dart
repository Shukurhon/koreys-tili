class Letter {
  final String character;
  final String romanization;
  final String pronunciation;
  final String example;
  final String exampleMeaning;
  final bool isVowel;

  const Letter({
    required this.character,
    required this.romanization,
    required this.pronunciation,
    required this.example,
    required this.exampleMeaning,
    required this.isVowel,
  });
}
