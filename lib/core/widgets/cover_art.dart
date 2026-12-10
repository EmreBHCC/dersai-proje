import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_text_styles.dart';
import '../utils/initials.dart';

class CoverArt extends StatelessWidget {
  const CoverArt({
    super.key,
    required this.seed,
    required this.color,
    required this.title,
    required this.borderRadius,
    this.labelSize = 26,
    this.centerChild,
    this.watermarkIcon,
    this.showBadge = true,
  });

  final String seed;
  final Color color;
  final String title;
  final BorderRadius borderRadius;
  final double labelSize;
  final Widget? centerChild;
  final IconData? watermarkIcon;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shortest = constraints.biggest.shortestSide;

          return Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: CustomPaint(
                  painter: _CoverArtPainter(
                    seed: seed,
                    color: color,
                    subdued: Theme.of(context).brightness == Brightness.dark,
                  ),
                ),
              ),
              if (watermarkIcon != null)
                Positioned(
                  right: -shortest * 0.12,
                  bottom: -shortest * 0.14,
                  child: Transform.rotate(
                    angle: -0.32,
                    child: Icon(
                      watermarkIcon,
                      size: shortest * 0.62,
                      color: Colors.white.withValues(alpha: 0.16),
                    ),
                  ),
                ),
              if (showBadge)
                Center(
                  child: _GlassBadge(
                    diameter: (shortest * 0.52).clamp(0.0, labelSize.sp * 2.6),
                    child:
                        centerChild ??
                        Text(
                          initialsOf(title),
                          style: AppTextStyles.statValue(
                            Colors.white,
                          ).copyWith(fontSize: labelSize.sp, letterSpacing: 1),
                        ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _GlassBadge extends StatelessWidget {
  const _GlassBadge({required this.diameter, required this.child});

  final double diameter;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      padding: EdgeInsets.all(diameter * 0.14),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.34),
            Colors.white.withValues(alpha: 0.12),
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.45),
          width: diameter * 0.025,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: diameter * 0.25,
            offset: Offset(0, diameter * 0.08),
          ),
        ],
      ),
      child: FittedBox(child: child),
    );
  }
}

class _CoverPalette {
  const _CoverPalette({
    required this.light,
    required this.base,
    required this.deep,
    required this.glow,
  });

  factory _CoverPalette.from(Color color, {required bool subdued}) {
    final hsl = HSLColor.fromColor(color);
    if (subdued) {
      return _CoverPalette(
        light: hsl.withLightness(math.min(hsl.lightness + 0.04, 0.8)).toColor(),
        base: color,
        deep: hsl.withLightness(hsl.lightness * 0.72).toColor(),
        glow: color,
      );
    }
    HSLColor shifted(double hueDelta) =>
        hsl.withHue((hsl.hue + hueDelta + 360) % 360);

    return _CoverPalette(
      light: shifted(26)
          .withLightness(math.min(hsl.lightness + 0.08, 0.78))
          .withSaturation(math.min(hsl.saturation + 0.08, 1))
          .toColor(),
      base: color,
      deep: shifted(-24).withLightness(hsl.lightness * 0.58).toColor(),
      glow: shifted(
        58,
      ).withLightness(math.min(hsl.lightness + 0.16, 0.84)).toColor(),
    );
  }

  final Color light;
  final Color base;
  final Color deep;
  final Color glow;
}

enum _CoverPattern { dots, rings, waves, stripes, crosses }

class _CoverArtPainter extends CustomPainter {
  const _CoverArtPainter({
    required this.seed,
    required this.color,
    required this.subdued,
  });

  final String seed;
  final Color color;
  final bool subdued;

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(seed.hashCode);
    final bounds = Offset.zero & size;
    final palette = _CoverPalette.from(color, subdued: subdued);
    final pattern =
        _CoverPattern.values[random.nextInt(_CoverPattern.values.length)];

    _paintBase(canvas, bounds, palette);
    if (!subdued) _paintGlows(canvas, size, random, palette);
    _paintPattern(canvas, size, random, pattern);
    _paintLighting(canvas, bounds);
  }

  void _paintBase(Canvas canvas, Rect bounds, _CoverPalette palette) {
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.light, palette.base, palette.deep],
          stops: const [0, 0.5, 1],
        ).createShader(bounds),
    );
  }

  void _paintGlows(
    Canvas canvas,
    Size size,
    math.Random random,
    _CoverPalette palette,
  ) {
    final glows = [
      (
        palette.glow,
        0.6,
        Offset(
          size.width * (0.7 + random.nextDouble() * 0.3),
          size.height * random.nextDouble() * 0.3,
        ),
      ),
      (
        palette.deep,
        0.5,
        Offset(
          size.width * random.nextDouble() * 0.3,
          size.height * (0.7 + random.nextDouble() * 0.3),
        ),
      ),
    ];

    for (final (glowColor, alpha, center) in glows) {
      final radius = size.longestSide * (0.55 + random.nextDouble() * 0.25);
      final circle = Rect.fromCircle(center: center, radius: radius);
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              glowColor.withValues(alpha: alpha),
              glowColor.withValues(alpha: 0),
            ],
          ).createShader(circle),
      );
    }
  }

  void _paintPattern(
    Canvas canvas,
    Size size,
    math.Random random,
    _CoverPattern pattern,
  ) {
    final unit = size.shortestSide;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = unit * 0.014
      ..color = Colors.white.withValues(alpha: 0.2);
    final fill = Paint()..color = Colors.white.withValues(alpha: 0.22);

    switch (pattern) {
      case _CoverPattern.dots:
        final gap = unit / 6.5;
        for (var x = gap / 2; x < size.width; x += gap) {
          for (var y = gap / 2; y < size.height; y += gap) {
            final fade = 1 - (y / size.height) * 0.7;
            canvas.drawCircle(
              Offset(x, y),
              unit * 0.016,
              fill..color = Colors.white.withValues(alpha: 0.24 * fade),
            );
          }
        }
      case _CoverPattern.rings:
        final center = Offset(
          random.nextBool() ? 0 : size.width,
          random.nextBool() ? 0 : size.height,
        );
        for (var i = 1; i <= 6; i++) {
          canvas.drawCircle(center, unit * 0.16 * i, stroke);
        }
      case _CoverPattern.waves:
        final amplitude = unit * 0.06;
        for (var i = 0; i < 4; i++) {
          final baseline = size.height * (0.2 + i * 0.2);
          final path = Path()..moveTo(0, baseline);
          for (var x = 0.0; x <= size.width; x += size.width / 24) {
            path.lineTo(
              x,
              baseline +
                  math.sin(x / size.width * math.pi * 2.4 + i) * amplitude,
            );
          }
          canvas.drawPath(path, stroke);
        }
      case _CoverPattern.stripes:
        final gap = unit / 5.5;
        final thin = stroke..color = Colors.white.withValues(alpha: 0.13);
        for (var x = -size.height; x < size.width; x += gap) {
          canvas.drawLine(
            Offset(x, size.height),
            Offset(x + size.height, 0),
            thin,
          );
        }
      case _CoverPattern.crosses:
        final gap = unit / 4;
        final arm = unit * 0.035;
        for (var x = gap / 2; x < size.width; x += gap) {
          for (var y = gap / 2; y < size.height; y += gap) {
            if (random.nextDouble() < 0.35) continue;
            canvas
              ..drawLine(Offset(x - arm, y), Offset(x + arm, y), stroke)
              ..drawLine(Offset(x, y - arm), Offset(x, y + arm), stroke);
          }
        }
    }
  }

  void _paintLighting(Canvas canvas, Rect bounds) {
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.22),
            Colors.white.withValues(alpha: 0),
            Colors.black.withValues(alpha: 0),
            Colors.black.withValues(alpha: 0.18),
          ],
          stops: const [0, 0.42, 0.62, 1],
        ).createShader(bounds),
    );
  }

  @override
  bool shouldRepaint(_CoverArtPainter oldDelegate) {
    return oldDelegate.seed != seed ||
        oldDelegate.color != color ||
        oldDelegate.subdued != subdued;
  }
}
