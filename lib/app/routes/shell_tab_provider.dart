import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ShellTab { home, notes, exams, courses, profile }

class ShellTabRequestNotifier extends Notifier<ShellTab?> {
  @override
  ShellTab? build() => null;

  void open(ShellTab tab) {
    state = null;
    state = tab;
  }
}

final shellTabRequestProvider =
    NotifierProvider<ShellTabRequestNotifier, ShellTab?>(
      ShellTabRequestNotifier.new,
    );
