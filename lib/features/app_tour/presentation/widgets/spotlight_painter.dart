import 'package:flutter/material.dart';

class SpotlightPainter extends CustomPainter {
  const SpotlightPainter({
    required this.hole,
    required this.radius,
    required this.scrimColor,
    required this.ringColor,
    required this.ringSpread,
    required this.ringWidth,
    required this.pulse,
  });

  final Rect? hole;
  final double radius;
  final Color scrimColor;
  final Color ringColor;
  final double ringSpread;
  final double ringWidth;
  final double pulse;

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Path()..addRect(Offset.zero & size);
    final scrimPaint = Paint()..color = scrimColor;
    final target = hole;

    if (target == null || target.isEmpty) {
      canvas.drawPath(screen, scrimPaint);
      return;
    }

    final cutout = Path()
      ..addRRect(RRect.fromRectAndRadius(target, Radius.circular(radius)));
    canvas.drawPath(
      Path.combine(PathOperation.difference, screen, cutout),
      scrimPaint,
    );

    if (pulse <= 0) return;

    final spread = ringSpread * pulse;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        target.inflate(spread),
        Radius.circular(radius + spread),
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = ringWidth
        ..color = ringColor.withValues(alpha: 1 - pulse),
    );
  }

  @override
  bool shouldRepaint(SpotlightPainter oldDelegate) {
    return oldDelegate.hole != hole ||
        oldDelegate.pulse != pulse ||
        oldDelegate.radius != radius ||
        oldDelegate.scrimColor != scrimColor ||
        oldDelegate.ringColor != ringColor;
  }
}
