import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/notes/domain/note_document.dart';
import 'package:dersai/features/notes/presentation/widgets/note_reader/note_reader_view.dart';
import 'package:dersai/features/scanner/presentation/screens/image_source_screen.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const String _note = '''
# Hücre

Hücre canlıların en küçük yapı birimidir.

## Hücre Zarı

Hücre zarı **seçici geçirgendir**.

Örnekler:
- Oksijen zardan kolayca geçer.

## Organeller

1. Mitokondri enerji üretir.
2. Ribozom protein sentezler.

## Önemli Noktalar

- Zar seçici geçirgendir.
''';

Future<void> _pump(
  WidgetTester tester,
  Widget child,
  ThemeData Function() theme,
) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (_, _) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: theme(),
        home: child,
      ),
    ),
  );
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  for (final brightness in Brightness.values) {
    final name = brightness.name;
    ThemeData theme() => brightness == Brightness.light
        ? AppTheme.light(Colors.blue)
        : AppTheme.dark(Colors.blue);

    testWidgets('note reader renders sections in $name theme', (tester) async {
      await _pump(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: NoteReaderView(
              document: NoteDocument.parse(_note),
              accent: Colors.teal,
            ),
          ),
        ),
        theme,
      );

      expect(find.text('Özet'), findsOneWidget);
      expect(find.text('İçindekiler'), findsOneWidget);
      expect(find.text('Örnek'), findsOneWidget);
      expect(find.text('Önemli Noktalar'), findsWidgets);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Hücre Zarı').last);
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('Örnek'), findsNothing);
    });

    testWidgets('image source screen renders in $name theme', (tester) async {
      await _pump(tester, const ImageSourceScreen(), theme);

      expect(find.text('Kameradan Çek'), findsOneWidget);
      expect(find.text('Galeriden Seç'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
