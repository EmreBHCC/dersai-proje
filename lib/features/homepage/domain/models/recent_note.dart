import 'package:flutter/material.dart';

class RecentNote {
  const RecentNote({
    required this.id,
    required this.title,
    required this.typeIcon,
    required this.dayLabel,
    required this.courseName,
    required this.accentColor,
  });

  final String id;
  final String title;
  final IconData typeIcon;
  final String dayLabel;
  final String? courseName;
  final Color accentColor;
}
