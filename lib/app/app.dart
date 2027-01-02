import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/providers/app_locale_provider.dart';
import '../l10n/app_localizations.dart';
import 'routes/auth_gate.dart';
import 'theme/accent_color_provider.dart';
import 'theme/app_theme.dart';
import 'theme/theme_mode_provider.dart';

class DersaiApp extends ConsumerWidget {
  const DersaiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final accent = ref.watch(accentOptionProvider);
    final locale = ref.watch(appLocaleProvider);

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'DersAI',
          locale: locale,
          supportedLocales: AppLocales.supported,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(accent.light),
          darkTheme: AppTheme.dark(accent.dark),
          themeMode: themeMode,
          home: const AuthGate(),
        );
      },
    );
  }
}
