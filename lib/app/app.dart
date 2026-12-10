import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Dersai',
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
