import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_theme_extension.dart';

class ScanHeroIllustration extends StatefulWidget {
  const ScanHeroIllustration({super.key});

  @override
  State<ScanHeroIllustration> createState() => _ScanHeroIllustrationState();
}

class _ScanHeroIllustrationState extends State<ScanHeroIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scan = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _scan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final pageWidth = 112.w;
    final pageHeight = 140.h;

    return Container(
      height: 190.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primary.withValues(alpha: 0.16),
            primary.withValues(alpha: 0.04),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: SizedBox(
        width: pageWidth + 28.w,
        height: pageHeight + 28.w,
        child: CustomPaint(
          painter: _ViewfinderPainter(color: primary, cornerLength: 20.w),
          child: Center(
            child: SizedBox(
              width: pageWidth,
              height: pageHeight,
              child: Stack(
                children: [
                  const Positioned.fill(child: _NotePage()),
                  AnimatedBuilder(
                    animation: _scan,
                    builder: (context, child) => Positioned(
                      left: 0,
                      right: 0,
                      top:
                          Curves.easeInOut.transform(_scan.value) *
                          (pageHeight - 4.h),
                      child: child!,
                    ),
                    child: _ScanLine(color: primary),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NotePage extends StatelessWidget {
  const _NotePage();

  static const List<double> _lineFractions = [0.6, 0.9, 0.8, 0.95, 0.5, 0.85];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lineColor = context.appColors.border;

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.scrim.withValues(alpha: 0.08),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final fraction in _lineFractions)
              Container(
                width: constraints.maxWidth * fraction,
                height: 6.h,
                decoration: BoxDecoration(
                  color: lineColor,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ScanLine extends StatelessWidget {
  const _ScanLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0),
            color,
            color.withValues(alpha: 0),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.5),
            blurRadius: 10.r,
            spreadRadius: 1.r,
          ),
        ],
      ),
    );
  }
}

class _ViewfinderPainter extends CustomPainter {
  const _ViewfinderPainter({required this.color, required this.cornerLength});

  final Color color;
  final double cornerLength;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final length = cornerLength;
    final right = size.width;
    final bottom = size.height;

    final path = Path()
      ..moveTo(0, length)
      ..lineTo(0, 0)
      ..lineTo(length, 0)
      ..moveTo(right - length, 0)
      ..lineTo(right, 0)
      ..lineTo(right, length)
      ..moveTo(right, bottom - length)
      ..lineTo(right, bottom)
      ..lineTo(right - length, bottom)
      ..moveTo(length, bottom)
      ..lineTo(0, bottom)
      ..lineTo(0, bottom - length);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ViewfinderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.cornerLength != cornerLength;
  }
}
