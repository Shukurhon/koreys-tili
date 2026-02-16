class GrammarRule {
  final String title;
  final String description;
  final List<GrammarExample> examples;

  const GrammarRule({
    required this.title,
    required this.description,
    required this.examples,
  });
}

class GrammarExample {
  final String korean;
  final String uzbek;
  final String romanization;

  const GrammarExample({
    required this.korean,
    required this.uzbek,
    required this.romanization,
  });
}
