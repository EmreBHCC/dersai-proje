import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/auth/presentation/screens/signup_screen.dart';
import 'package:dersai/features/legal/data/legal_documents.dart';
import 'package:dersai/features/legal/presentation/screens/legal_document_screen.dart';
import 'package:dersai/features/profile/presentation/providers/account_deletion_provider.dart';
import 'package:dersai/features/profile/presentation/widgets/delete_account_dialog.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingAccountDeletion implements AccountDeletion {
  _RecordingAccountDeletion({this.error});

  final Object? error;
  int calls = 0;

  @override
  Future<void> deleteAccount() async {
    calls++;
    final failure = error;
    if (failure != null) throw failure;
  }
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  Brightness brightness = Brightness.light,
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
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

class _DialogLauncher extends StatefulWidget {
  const _DialogLauncher();

  @override
  State<_DialogLauncher> createState() => _DialogLauncherState();
}

class _DialogLauncherState extends State<_DialogLauncher> {
  bool? _result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: () async {
                final deleted = await DeleteAccountDialog.show(context);
                setState(() => _result = deleted);
              },
              child: const Text('open'),
            ),
            Text('result: $_result'),
          ],
        ),
      ),
    );
  }
}

void main() {
  group('LegalDocumentScreen', () {
    for (final brightness in Brightness.values) {
      testWidgets('renders the privacy policy in ${brightness.name} mode', (
        tester,
      ) async {
        await _pump(
          tester,
          const LegalDocumentScreen(document: LegalDocuments.privacyPolicy),
          brightness: brightness,
        );

        expect(find.text('Gizlilik Politikası'), findsOneWidget);
        expect(find.textContaining('Son güncelleme'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Saklama süresi ve hesap silme'),
          300,
        );
        expect(find.textContaining('Profil → Hesabı Sil'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('renders every section of the terms of use', (tester) async {
      await _pump(
        tester,
        const LegalDocumentScreen(document: LegalDocuments.termsOfUse),
      );

      for (final section in LegalDocuments.termsOfUse.sections) {
        await tester.scrollUntilVisible(find.text(section.heading), 300);
        expect(find.text(section.heading), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('signup links open the terms of use', (tester) async {
    await _pump(tester, const SignupScreen());

    final notice = find.textContaining('Kullanım Şartları', findRichText: true);
    await tester.ensureVisible(notice);
    await tester.tapOnText(find.textRange.ofSubstring('Kullanım Şartları'));
    await _settle(tester);

    expect(find.byType(LegalDocumentScreen), findsOneWidget);
    expect(find.text('Hizmet'), findsOneWidget);
  });

  group('DeleteAccountDialog', () {
    testWidgets('cancelling keeps the account', (tester) async {
      final deletion = _RecordingAccountDeletion();
      await _pump(
        tester,
        const _DialogLauncher(),
        overrides: [accountDeletionProvider.overrideWithValue(deletion)],
      );

      await tester.tap(find.text('open'));
      await _settle(tester);
      expect(find.text('Bu işlem geri alınamaz.'), findsOneWidget);

      await tester.tap(find.text('Vazgeç'));
      await _settle(tester);

      expect(deletion.calls, 0);
      expect(find.text('result: false'), findsOneWidget);
    });

    testWidgets('confirming deletes the account', (tester) async {
      final deletion = _RecordingAccountDeletion();
      await _pump(
        tester,
        const _DialogLauncher(),
        brightness: Brightness.dark,
        overrides: [accountDeletionProvider.overrideWithValue(deletion)],
      );

      await tester.tap(find.text('open'));
      await _settle(tester);
      await tester.tap(find.text('Hesabı Sil'));
      await _settle(tester);

      expect(deletion.calls, 1);
      expect(find.text('result: true'), findsOneWidget);
    });

    testWidgets('a failure keeps the dialog open with a message', (
      tester,
    ) async {
      final deletion = _RecordingAccountDeletion(error: Exception('offline'));
      await _pump(
        tester,
        const _DialogLauncher(),
        overrides: [accountDeletionProvider.overrideWithValue(deletion)],
      );

      await tester.tap(find.text('open'));
      await _settle(tester);
      await tester.tap(find.text('Hesabı Sil'));
      await _settle(tester);

      expect(deletion.calls, 1);
      expect(find.byType(DeleteAccountDialog), findsOneWidget);
      expect(
        find.text('Bir şeyler ters gitti. Lütfen tekrar dene.'),
        findsOneWidget,
      );
    });
  });
}
