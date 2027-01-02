class LegalSection {
  const LegalSection({
    required this.heading,
    this.paragraphs = const [],
    this.bullets = const [],
  });

  final String heading;
  final List<String> paragraphs;
  final List<String> bullets;
}

class LegalDocument {
  const LegalDocument({
    required this.title,
    required this.lastUpdated,
    required this.introduction,
    required this.sections,
  });

  final String title;
  final String lastUpdated;
  final String introduction;
  final List<LegalSection> sections;
}
