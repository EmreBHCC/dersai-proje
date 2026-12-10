class Flashcard {
  const Flashcard({
    required this.id,
    required this.front,
    required this.back,
    this.box = minBox,
  });

  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      id: json['id'] as String,
      front: json['front'] as String? ?? '',
      back: json['back'] as String? ?? '',
      box: json['box'] as int? ?? minBox,
    );
  }

  static const int minBox = 1;
  static const int maxBox = 3;

  final String id;
  final String front;
  final String back;
  final int box;

  bool get isMastered => box >= maxBox;

  Flashcard withBox(int value) {
    return Flashcard(
      id: id,
      front: front,
      back: back,
      box: value.clamp(minBox, maxBox),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'front': front, 'back': back, 'box': box};
  }
}
