import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/app_tour_step.dart';

enum AppTourArrowSide { none, top, bottom }

class AppTourBubble extends StatelessWidget {
  const AppTourBubble({
    super.key,
    required this.step,
    required this.stepIndex,
    required this.stepCount,
    required this.onNext,
    required this.onSkip,
    this.arrowSide = AppTourArrowSide.none,
    this.arrowCenterX = 0,
  });

  final AppTourStep step;
  final int stepIndex;
  final int stepCount;
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final AppTourArrowSide arrowSide;
  final double arrowCenterX;

  bool get _isLast => stepIndex == stepCount - 1;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surface;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (arrowSide == AppTourArrowSide.top)
          _BubbleArrow(color: color, centerX: arrowCenterX, pointsUp: true),
        _BubbleCard(
          step: step,
          stepIndex: stepIndex,
          stepCount: stepCount,
          isLast: _isLast,
          onNext: onNext,
          onSkip: onSkip,
        ),
        if (arrowSide == AppTourArrowSide.bottom)
          _BubbleArrow(color: color, centerX: arrowCenterX, pointsUp: false),
      ],
    );
  }
}

class _BubbleCard extends StatelessWidget {
  const _BubbleCard({
    required this.step,
    required this.stepIndex,
    required this.stepCount,
    required this.isLast,
    required this.onNext,
    required this.onSkip,
  });

  final AppTourStep step;
  final int stepIndex;
  final int stepCount;
  final bool isLast;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md + 2.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.scrim.withValues(alpha: 0.25),
            blurRadius: 24.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _StepIcon(icon: step.icon),
              SizedBox(width: AppSpacing.sm + 4.w),
              Expanded(
                child: Text(
                  step.title,
                  style: AppTextStyles.sectionTitle(
                    theme.colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                '${stepIndex + 1}/$stepCount',
                style: AppTextStyles.metadata(appColors.textTertiary),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm + 4.h),
          Text(
            step.description,
            style: AppTextStyles.body(
              appColors.textSecondary,
            ).copyWith(height: 1.45),
          ),
          SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _StepDots(count: stepCount, activeIndex: stepIndex),
              const Spacer(),
              if (!isLast)
                TextButton(onPressed: onSkip, child: const Text('Atla')),
              SizedBox(width: AppSpacing.xs),
              FilledButton(
                onPressed: onNext,
                child: Text(isLast ? 'Başlayalım' : 'İleri'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      width: 40.w,
      height: 40.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 22.sp, color: primary),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final inactive = context.appColors.border;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            margin: EdgeInsets.only(right: 4.w),
            width: i == activeIndex ? 16.w : 6.w,
            height: 6.w,
            decoration: BoxDecoration(
              color: i <= activeIndex ? primary : inactive,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
      ],
    );
  }
}

class _BubbleArrow extends StatelessWidget {
  const _BubbleArrow({
    required this.color,
    required this.centerX,
    required this.pointsUp,
  });

  final Color color;
  final double centerX;
  final bool pointsUp;

  @override
  Widget build(BuildContext context) {
    final arrowWidth = 22.w;
    final arrowHeight = 11.h;
    final edgeInset = AppRadius.lg;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxLeft = constraints.maxWidth - edgeInset - arrowWidth;
        final left = (centerX - arrowWidth / 2).clamp(edgeInset, maxLeft);

        return SizedBox(
          width: double.infinity,
          height: arrowHeight,
          child: Stack(
            children: [
              Positioned(
                left: left,
                child: CustomPaint(
                  size: Size(arrowWidth, arrowHeight),
                  painter: _ArrowPainter(color: color, pointsUp: pointsUp),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter({required this.color, required this.pointsUp});

  final Color color;
  final bool pointsUp;

  @override
  void paint(Canvas canvas, Size size) {
    final path = pointsUp
        ? (Path()
            ..moveTo(0, size.height)
            ..lineTo(size.width / 2, 0)
            ..lineTo(size.width, size.height))
        : (Path()
            ..moveTo(0, 0)
            ..lineTo(size.width / 2, size.height)
            ..lineTo(size.width, 0));
    canvas.drawPath(path..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_ArrowPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.pointsUp != pointsUp;
  }
}
