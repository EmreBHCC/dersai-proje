import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

abstract final class AppShadows {
  static List<BoxShadow> card(Brightness brightness) {
    if (brightness == Brightness.dark) return const [];
    return [
      BoxShadow(
        color: AppColors.shadow.withValues(alpha: 0.06),
        blurRadius: 18.r,
        offset: Offset(0, 6.h),
      ),
      BoxShadow(
        color: AppColors.shadow.withValues(alpha: 0.04),
        blurRadius: 2.r,
        offset: Offset(0, 1.h),
      ),
    ];
  }
}
