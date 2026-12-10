import 'package:flutter/material.dart';

const List<(List<String>, IconData)> _subjectIcons = [
  (
    ['matematik', 'calculus', 'analiz', 'cebir', 'geometri', 'istatistik'],
    Icons.functions_rounded,
  ),
  (['fizik', 'mekanik', 'elektrik'], Icons.bolt_rounded),
  (['kimya'], Icons.science_rounded),
  (['biyoloji', 'genetik', 'anatomi'], Icons.eco_rounded),
  (['tarih', 'inkılap'], Icons.history_edu_rounded),
  (['coğrafya', 'cografya'], Icons.public_rounded),
  (
    ['edebiyat', 'türkçe', 'turkce', 'dil ve anlatım'],
    Icons.auto_stories_rounded,
  ),
  (
    ['ingilizce', 'english', 'almanca', 'fransızca', 'yabancı dil'],
    Icons.translate_rounded,
  ),
  (
    ['programlama', 'bilgisayar', 'yazılım', 'algoritma', 'veri'],
    Icons.code_rounded,
  ),
  (['felsefe', 'mantık', 'psikoloji', 'sosyoloji'], Icons.psychology_rounded),
  (['müzik', 'muzik'], Icons.music_note_rounded),
  (['resim', 'sanat', 'tasarım'], Icons.palette_rounded),
  (['ekonomi', 'muhasebe', 'finans', 'işletme'], Icons.trending_up_rounded),
  (['hukuk'], Icons.gavel_rounded),
  (['beden', 'spor'], Icons.sports_soccer_rounded),
  (['din', 'ahlak'], Icons.menu_book_rounded),
];

IconData courseIconFor(String courseName) {
  final name = courseName.toLowerCase();
  for (final (keywords, icon) in _subjectIcons) {
    if (keywords.any(name.contains)) return icon;
  }
  return Icons.school_rounded;
}
