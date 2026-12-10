import 'package:flutter/material.dart';

abstract final class AppTourTargets {
  static final GlobalKey summary = GlobalKey(debugLabel: 'tour-summary');
  static final GlobalKey scan = GlobalKey(debugLabel: 'tour-scan');
  static final GlobalKey voice = GlobalKey(debugLabel: 'tour-voice');
  static final GlobalKey studyTools = GlobalKey(debugLabel: 'tour-tools');
  static final GlobalKey notesTab = GlobalKey(debugLabel: 'tour-notes');
  static final GlobalKey examsTab = GlobalKey(debugLabel: 'tour-exams');
  static final GlobalKey coursesTab = GlobalKey(debugLabel: 'tour-courses');
  static final GlobalKey profileTab = GlobalKey(debugLabel: 'tour-profile');
}
