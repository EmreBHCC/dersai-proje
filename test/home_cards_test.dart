import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/homepage/domain/models/course.dart';
import 'package:dersai/features/homepage/domain/models/recent_note.dart';
import 'package:dersai/features/homepage/presentation/widgets/courses_section.dart';
import 'package:dersai/features/homepage/presentation/widgets/recent_notes_section.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const List<RecentNote> _notes = [
  RecentNote(
    id: 'n1',
    title: 'Türev kuralları ve zincir kuralı üzerine uzun bir başlık',
    typeIcon: Icons.document_scanner_rounded,
    dayLabel: 'Bugün',
    courseName: 'Matematik',
    accentColor: Colors.blue,
  ),
  RecentNote(
    id: 'n2',
    title: 'Kısa',
    typeIcon: Icons.mic_rounded,
    dayLabel: 'Dün',
    courseName: null,
    accentColor: Colors.pink,
  ),
];

const List<Course> _courses = [
  Course(
    id: 'c1',
    name: 'Matematik',
    icon: Icons.calculate_rounded,
    color: Colors.blue,
    noteCount: 4,
    scheduleLabel: 'Pzt, Çar',
    isToday: true,
  ),
];

Future<void> _pump(WidgetTester tester, double textScale) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          theme: AppTheme.light(Colors.blue),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const RecentNotesSection(notes: AsyncData(_notes)),
                  CoursesSection(
                    courses: _courses,
                    onCourseTap: (_) {},
                    onAddCourse: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  for (final scale in [1.0, 1.3]) {
    testWidgets('home cards lay out without overflow at text scale $scale', (
      tester,
    ) async {
      await _pump(tester, scale);
      expect(tester.takeException(), isNull);
      expect(find.text('Matematik · Bugün'), findsOneWidget);
      expect(find.text('Dün'), findsOneWidget);
      expect(find.text('Bugün'), findsWidgets);
    });
  }
}
