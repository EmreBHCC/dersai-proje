enum NoteBlockType { paragraph, bullets, numbered, examples, quote }

class NoteBlock {
  const NoteBlock({required this.type, required this.lines});

  final NoteBlockType type;
  final List<String> lines;

  String get text => lines.join(' ');
}

class NoteSection {
  const NoteSection({required this.heading, required this.blocks});

  final String heading;
  final List<NoteBlock> blocks;

  bool get isKeyPoints {
    final lower = heading.toLowerCase();
    return lower.contains('önemli') || lower.contains('akılda');
  }
}

class NoteDocument {
  const NoteDocument({
    required this.title,
    required this.intro,
    required this.sections,
    required this.wordCount,
  });

  final String? title;
  final List<NoteBlock> intro;
  final List<NoteSection> sections;
  final int wordCount;

  static const int _wordsPerMinute = 180;

  int get readingMinutes {
    final minutes = (wordCount / _wordsPerMinute).ceil();
    return minutes < 1 ? 1 : minutes;
  }

  bool get isEmpty => intro.isEmpty && sections.isEmpty;

  factory NoteDocument.parse(String markdown) {
    return _NoteDocumentParser(markdown).parse();
  }
}

class _NoteDocumentParser {
  _NoteDocumentParser(this.source);

  final String source;

  static final RegExp _titlePattern = RegExp(r'^#\s+(.*)$');
  static final RegExp _heading = RegExp(r'^#{2,6}\s+(.*)$');
  static final RegExp _bullet = RegExp(r'^[-*•]\s+(.*)$');
  static final RegExp _numbered = RegExp(r'^\d+[.)]\s+(.*)$');
  static final RegExp _quote = RegExp(r'^>\s?(.*)$');
  static final RegExp _examplesLabel = RegExp(
    r'^(\*\*)?örnek(ler)?(\*\*)?:?(\*\*)?$',
    caseSensitive: false,
  );

  String? _documentTitle;
  final List<NoteBlock> _intro = [];
  final List<NoteSection> _sections = [];
  String? _currentHeading;
  List<NoteBlock> _currentBlocks = [];
  NoteBlockType? _pendingType;
  List<String> _pendingLines = [];
  bool _expectExamples = false;

  NoteDocument parse() {
    for (final rawLine in source.split('\n')) {
      _consume(rawLine.trim());
    }
    _flushBlock();
    _flushSection();

    final wordCount = source
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty && !word.startsWith('#'))
        .length;

    return NoteDocument(
      title: _documentTitle,
      intro: List.unmodifiable(_intro),
      sections: List.unmodifiable(_sections),
      wordCount: wordCount,
    );
  }

  void _consume(String line) {
    if (line.isEmpty) {
      if (_pendingType == NoteBlockType.paragraph) _flushBlock();
      return;
    }

    final title = _titlePattern.firstMatch(line);
    if (title != null && _documentTitle == null && _sections.isEmpty) {
      _flushBlock();
      _documentTitle = title.group(1)!.trim();
      return;
    }

    final heading = _heading.firstMatch(line) ?? title;
    if (heading != null) {
      _flushBlock();
      _flushSection();
      _currentHeading = heading.group(1)!.trim();
      return;
    }

    if (_examplesLabel.hasMatch(line)) {
      _flushBlock();
      _expectExamples = true;
      return;
    }

    final bullet = _bullet.firstMatch(line);
    if (bullet != null) {
      final type = _expectExamples
          ? NoteBlockType.examples
          : NoteBlockType.bullets;
      _append(type, bullet.group(1)!.trim());
      return;
    }

    final numbered = _numbered.firstMatch(line);
    if (numbered != null) {
      _append(NoteBlockType.numbered, numbered.group(1)!.trim());
      return;
    }

    final quote = _quote.firstMatch(line);
    if (quote != null) {
      _append(NoteBlockType.quote, quote.group(1)!.trim());
      return;
    }

    _expectExamples = false;
    _append(NoteBlockType.paragraph, line);
  }

  void _append(NoteBlockType type, String line) {
    if (_pendingType != type) {
      _flushBlock();
      _pendingType = type;
    }
    _pendingLines.add(line);
  }

  void _flushBlock() {
    final type = _pendingType;
    if (type != null && _pendingLines.isNotEmpty) {
      final block = NoteBlock(
        type: type,
        lines: List.unmodifiable(_pendingLines),
      );
      (_currentHeading == null ? _intro : _currentBlocks).add(block);
    }
    if (type == NoteBlockType.examples) _expectExamples = false;
    _pendingType = null;
    _pendingLines = [];
  }

  void _flushSection() {
    final heading = _currentHeading;
    if (heading != null) {
      _sections.add(
        NoteSection(
          heading: heading,
          blocks: List.unmodifiable(_currentBlocks),
        ),
      );
    }
    _currentHeading = null;
    _currentBlocks = [];
    _expectExamples = false;
  }
}
