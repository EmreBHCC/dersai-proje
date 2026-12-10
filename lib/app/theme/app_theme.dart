import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_text_styles.dart';
import 'app_theme_extension.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light(Color primary) {
    return _build(
      brightness: Brightness.light,
      background: AppColors.lightBackground,
      colorScheme: ColorScheme.light(
        primary: primary,
        onPrimary: foregroundOn(primary),
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextPrimary,
      ),
      extension: AppThemeExtension.light,
    );
  }

  static ThemeData dark(Color primary) {
    return _build(
      brightness: Brightness.dark,
      background: AppColors.darkBackground,
      colorScheme: ColorScheme.dark(
        primary: primary,
        onPrimary: foregroundOn(primary),
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextPrimary,
      ),
      extension: AppThemeExtension.dark,
    );
  }

  static Color foregroundOn(Color color) {
    return ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? AppColors.lightSurface
        : AppColors.lightTextPrimary;
  }

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required ColorScheme colorScheme,
    required AppThemeExtension extension,
  }) {
    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: colorScheme,
      fontFamily: GoogleFonts.inter().fontFamily,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );

    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      extensions: [extension],
      appBarTheme: _appBarTheme(background, colorScheme),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) =>
            Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp),
        closeButtonIconBuilder: (_) => Icon(Icons.close_rounded, size: 20.sp),
      ),
      dividerTheme: DividerThemeData(
        color: extension.border,
        thickness: 1,
        space: 1,
      ),
      iconButtonTheme: _iconButtonTheme(colorScheme, extension),
      filledButtonTheme: _filledButtonTheme(colorScheme, brightness),
      elevatedButtonTheme: _elevatedButtonTheme(colorScheme, brightness),
      outlinedButtonTheme: _outlinedButtonTheme(colorScheme, extension),
      textButtonTheme: _textButtonTheme(colorScheme),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 6,
        highlightElevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.onSurface,
        contentTextStyle: AppTextStyles.body(colorScheme.surface),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        titleTextStyle: AppTextStyles.sectionTitle(colorScheme.onSurface),
        contentTextStyle: AppTextStyles.body(extension.textSecondary),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        textStyle: AppTextStyles.body(colorScheme.onSurface),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
    );
  }

  static AppBarTheme _appBarTheme(Color background, ColorScheme colorScheme) {
    return AppBarTheme(
      backgroundColor: background,
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: AppTextStyles.cardTitle(
        colorScheme.onSurface,
      ).copyWith(fontSize: 18.sp, fontWeight: FontWeight.w700),
    );
  }

  static IconButtonThemeData _iconButtonTheme(
    ColorScheme colorScheme,
    AppThemeExtension extension,
  ) {
    return IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: extension.surfaceMuted,
        foregroundColor: colorScheme.onSurface,
        disabledBackgroundColor: extension.surfaceMuted.withValues(alpha: 0.5),
        disabledForegroundColor: extension.textTertiary,
        fixedSize: Size(40.w, 40.w),
        minimumSize: Size(40.w, 40.w),
        padding: EdgeInsets.zero,
        iconSize: 20.sp,
        side: BorderSide(color: extension.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm + 2.r),
        ),
      ),
    );
  }

  static double _buttonElevation(Brightness brightness) =>
      brightness == Brightness.light ? 4 : 0;

  static RoundedRectangleBorder get _buttonShape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md));

  static FilledButtonThemeData _filledButtonTheme(
    ColorScheme colorScheme,
    Brightness brightness,
  ) {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        minimumSize: Size(64.w, 48.h),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        elevation: _buttonElevation(brightness),
        shadowColor: colorScheme.primary.withValues(alpha: 0.45),
        shape: _buttonShape,
        textStyle: AppTextStyles.buttonLabel(
          colorScheme.onPrimary,
        ).copyWith(fontSize: 16.sp, fontWeight: FontWeight.w700),
      ),
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme(
    ColorScheme colorScheme,
    Brightness brightness,
  ) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        minimumSize: Size(64.w, 48.h),
        elevation: _buttonElevation(brightness),
        shadowColor: colorScheme.primary.withValues(alpha: 0.45),
        shape: _buttonShape,
        textStyle: AppTextStyles.buttonLabel(
          colorScheme.onPrimary,
        ).copyWith(fontSize: 16.sp, fontWeight: FontWeight.w700),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme(
    ColorScheme colorScheme,
    AppThemeExtension extension,
  ) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        minimumSize: Size(64.w, 48.h),
        side: BorderSide(
          color: colorScheme.primary.withValues(alpha: 0.5),
          width: 1.5,
        ),
        shape: _buttonShape,
        textStyle: AppTextStyles.buttonLabel(
          colorScheme.primary,
        ).copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  static TextButtonThemeData _textButtonTheme(ColorScheme colorScheme) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        shape: _buttonShape,
        textStyle: AppTextStyles.buttonLabel(
          colorScheme.primary,
        ).copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
