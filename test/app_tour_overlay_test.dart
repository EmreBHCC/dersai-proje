import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/app_tour/domain/models/app_tour_step.dart';
import 'package:dersai/features/app_tour/presentation/widgets/app_tour_overlay.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

final GlobalKey _targetKey = GlobalKey();

List<AppTourStep> _steps() => [
  const AppTourStep(
    title: 'Hoş geldin',
    description: 'Giriş',
    icon: Icons.waving_hand_rounded,
  ),
  AppTourStep(
    targetKey: _targetKey,
    title: 'Hedef',
    description: 'Hedef açıklaması',
    icon: Icons.star_rounded,
  ),
  const AppTourStep(
    title: 'Bitti',
    description: 'Son',
    icon: Icons.check_rounded,
  ),
];

Future<void> _pumpHost(WidgetTester tester) async {
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (_, _) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,

        theme: AppTheme.light(Colors.blue),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(key: _targetKey, width: 80, height: 40),
                  ElevatedButton(
                    onPressed: () => AppTourOverlay.show(context, _steps()),
                    child: const Text('Başlat'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets('walks through every step and closes on the last one', (
    tester,
  ) async {
    await _pumpHost(tester);
    await tester.tap(find.text('Başlat'));
    await _settle(tester);

    expect(find.text('Hoş geldin'), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);

    await tester.tap(find.text('İleri'));
    await _settle(tester);
    expect(find.text('Hedef'), findsOneWidget);
    expect(find.text('2/3'), findsOneWidget);

    await tester.tapAt(const Offset(5, 5));
    await _settle(tester);
    expect(find.text('Bitti'), findsOneWidget);
    expect(find.text('Atla'), findsNothing);

    await tester.tap(find.text('Başlayalım'));
    await _settle(tester);
    expect(find.byType(AppTourOverlay), findsNothing);
  });

  testWidgets('skip closes the tour immediately', (tester) async {
    await _pumpHost(tester);
    await tester.tap(find.text('Başlat'));
    await _settle(tester);

    await tester.tap(find.text('Atla'));
    await _settle(tester);
    expect(find.byType(AppTourOverlay), findsNothing);
  });
}
