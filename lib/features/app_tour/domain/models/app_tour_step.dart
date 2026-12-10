import 'package:flutter/material.dart';

class AppTourStep {
  const AppTourStep({
    required this.title,
    required this.description,
    required this.icon,
    this.targetKey,
  });

  final String title;
  final String description;
  final IconData icon;
  final GlobalKey? targetKey;

  bool get hasTarget => targetKey != null;
}
