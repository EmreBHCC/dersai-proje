import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  setUp(() {
    binding.platformDispatcher
      ..localeTestValue = const Locale('tr')
      ..localesTestValue = const [Locale('tr')];
  });
  await testMain();
}
