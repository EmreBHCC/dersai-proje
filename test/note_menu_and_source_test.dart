import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/notes/presentation/widgets/note_actions_menu.dart';
import 'package:dersai/features/notes/presentation/widgets/note_source_sheet.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester, Widget home) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (_, _) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.light(Colors.blue),
        home: home,
      ),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('note menu lists the ai tools and reports the choice', (
    tester,
  ) async {
    NoteMenuAction? selected;
    await _pump(
      tester,
      Scaffold(
        appBar: AppBar(
          actions: [
            NoteActionsMenu(
              busy: false,
              onSelected: (action) => selected = action,
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.more_vert_rounded));
    await tester.pumpAndSettle();

    expect(find.text('YAPAY ZEKA İLE'), findsOneWidget);
    for (final action in NoteMenuAction.values) {
      expect(find.text(action.label), findsOneWidget);
    }

    await tester.tap(find.text('Soru üret'));
    await tester.pumpAndSettle();
    expect(selected, NoteMenuAction.quiz);
  });

  testWidgets('note source sheet offers photo and voice', (tester) async {
    await _pump(
      tester,
      const Scaffold(body: NoteSourceSheet(courseName: 'Fizik')),
    );

    expect(find.text('Fotoğraftan Not'), findsOneWidget);
    expect(find.text('Sesli Not'), findsOneWidget);
    expect(find.text('Fizik dersine kaydedilecek.'), findsOneWidget);
  });
}
