import 'package:flutter/material.dart';

class ProfileBadge {
  const ProfileBadge({
    required this.id,
    required this.icon,
    required this.label,
    required this.unlocked,
  });

  final String id;
  final IconData icon;
  final String label;
  final bool unlocked;
}
