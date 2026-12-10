import 'package:flutter/material.dart';

class Exam {
  const Exam({
    required this.id,
    required this.courseId,
    required this.title,
    required this.courseName,
    required this.courseColor,
    required this.date,
    required this.timeRange,
    required this.location,
    required this.instructor,
    required this.description,
    this.durationMinutes,
  });

  final String id;
  final String courseId;
  final String title;
  final String courseName;
  final Color courseColor;
  final DateTime date;
  final String timeRange;
  final String location;
  final String instructor;
  final String description;
  final int? durationMinutes;
}
