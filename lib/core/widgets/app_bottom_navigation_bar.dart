import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_radius.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/theme/app_theme_extension.dart';

class AppBottomNavItem {
  const AppBottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.targetKey,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final Key? targetKey;
}

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onItemSelected,
  });

  final List<AppBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(top: BorderSide(color: appColors.border, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68.h,
          child: Row(
            children: List.generate(items.length, (index) {
              return _NavBarItem(
                key: items[index].targetKey,
                item: items[index],
                isActive: index == currentIndex,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onItemSelected(index);
                },
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    super.key,
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final primary = theme.colorScheme.primary;
    final color = isActive ? primary : appColors.textTertiary;
    const duration = Duration(milliseconds: 260);

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              width: isActive ? 56.w : 36.w,
              height: 30.h,
              decoration: BoxDecoration(
                color: isActive
                    ? primary.withValues(alpha: 0.14)
                    : primary.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: AnimatedScale(
                scale: isActive ? 1.12 : 1,
                duration: duration,
                curve: Curves.easeOutBack,
                child: Icon(
                  isActive ? item.activeIcon : item.icon,
                  size: 23.sp,
                  color: color,
                ),
              ),
            ),
            SizedBox(height: 4.h),
            AnimatedDefaultTextStyle(
              duration: duration,
              style: AppTextStyles.navLabel(color).copyWith(
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
              child: Text(item.label, maxLines: 1),
            ),
          ],
        ),
      ),
    );
  }
}
