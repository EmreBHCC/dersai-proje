import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/courses/domain/models/course_model.dart';
import 'package:dersai/features/courses/presentation/providers/add_course_providers.dart';
import 'package:dersai/features/courses/presentation/screens/add_course_screen.dart';
import 'package:dersai/features/exams/presentation/screens/add_exam_screen.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const List<CourseModel> _courses = [
  CourseModel(id: 'c1', userId: 'u', dersAdi: 'Matematik'),
  CourseModel(id: 'c2', userId: 'u', dersAdi: 'Fizik'),
];

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [myCoursesProvider.overrideWith((ref) async => _courses)],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          theme: brightness == Brightness.light
              ? AppTheme.light(Colors.blue)
              : AppTheme.dark(Colors.blue),
          home: screen,
        ),
      ),
    ),
  );
  await _settle(tester);
}

FilledButton _submitButton(WidgetTester tester) {
  return tester.widget<FilledButton>(
    find.byWidgetPredicate((widget) => widget is FilledButton),
  );
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('add course form renders in ${brightness.name}', (
      tester,
    ) async {
      await _pump(tester, const AddCourseScreen(), brightness: brightness);
      expect(tester.takeException(), isNull);
    });

    testWidgets('add exam form renders in ${brightness.name}', (tester) async {
      await _pump(tester, const AddExamScreen(), brightness: brightness);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('course preview follows the form', (tester) async {
    await _pump(tester, const AddCourseScreen());

    expect(_submitButton(tester).onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'Matematik');
    await tester.tap(find.text('Pzt'));
    await tester.tap(find.text('Çar'));
    await tester.ensureVisible(find.byIcon(Icons.add_rounded).first);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await _settle(tester);

    expect(find.text('Pazartesi, Çarşamba  ·  1 saat/hafta'), findsOneWidget);
    expect(find.byIcon(Icons.functions_rounded), findsOneWidget);
    expect(_submitButton(tester).onPressed, isNotNull);
  });

  testWidgets('exam shortcuts fill the form', (tester) async {
    await _pump(tester, const AddExamScreen());

    expect(find.text('Kaydetmek için bir ders seç.'), findsOneWidget);

    await tester.tap(find.text('Fizik'));
    await tester.tap(find.text('Vize'));
    await _settle(tester);
    await tester.ensureVisible(find.text('Yarın'));
    await tester.pump();
    await tester.tap(find.text('Yarın'));
    await _settle(tester);

    expect(find.text('Kaydetmek için bir ders seç.'), findsNothing);
    expect(find.text('Sınavın tarihini seç.'), findsNothing);
    expect(find.text('10:00'), findsOneWidget);
    expect(find.text('Vize'), findsNWidgets(3));
    expect(_submitButton(tester).onPressed, isNotNull);
  });
}
