import 'package:flutter/material.dart';

class Course {
  const Course({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.noteCount,
    required this.scheduleLabel,
    required this.isToday,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final int noteCount;
  final String? scheduleLabel;
  final bool isToday;
}
