import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_text_styles.dart';

class ScanPageThumbnail extends StatelessWidget {
  const ScanPageThumbnail({
    super.key,
    required this.file,
    required this.pageNumber,
    required this.onRemove,
  });

  final File file;
  final int pageNumber;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.file(file, fit: BoxFit.cover, cacheWidth: 600),
          Positioned(
            left: 8.w,
            bottom: 8.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(
                'Sayfa $pageNumber',
                style: AppTextStyles.metadata(Colors.white),
              ),
            ),
          ),
          Positioned(
            top: 6.w,
            right: 6.w,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                width: 30.w,
                height: 30.w,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close_rounded,
                  size: 18.sp,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
