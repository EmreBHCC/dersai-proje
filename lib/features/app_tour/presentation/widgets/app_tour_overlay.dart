import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../domain/models/app_tour_step.dart';
import 'app_tour_bubble.dart';
import 'spotlight_painter.dart';

class AppTourOverlay extends StatefulWidget {
  const AppTourOverlay({super.key, required this.steps});

  final List<AppTourStep> steps;

  static Future<void> show(BuildContext context, List<AppTourStep> steps) {
    return Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        opaque: false,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 220),
        pageBuilder: (_, _, _) => AppTourOverlay(steps: steps),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  State<AppTourOverlay> createState() => _AppTourOverlayState();
}

class _AppTourOverlayState extends State<AppTourOverlay>
    with TickerProviderStateMixin {
  late final AnimationController _move = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  int _index = 0;
  Rect? _from;
  Rect? _to;
  bool _bubbleVisible = false;

  AppTourStep get _step => widget.steps[_index];

  bool get _isLast => _index == widget.steps.length - 1;

  Rect? get _currentHole {
    final from = _from;
    final to = _to;
    if (from == null || to == null) return to;
    return Rect.lerp(from, to, Curves.easeInOutCubic.transform(_move.value));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showStep());
  }

  @override
  void dispose() {
    _move.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _showStep() async {
    setState(() => _bubbleVisible = false);
    final target = await _resolveTarget(_step);
    if (!mounted) return;

    final previous = _currentHole;
    setState(() {
      _from = previous ?? _collapsedAround(target);
      _to = target ?? _collapsedAround(previous);
    });
    await _move.forward(from: 0);
    if (mounted) setState(() => _bubbleVisible = true);
  }

  Rect? _collapsedAround(Rect? rect) {
    if (rect == null) return null;
    return Rect.fromCenter(center: rect.center, width: 0, height: 0);
  }

  Future<Rect?> _resolveTarget(AppTourStep step) async {
    final targetContext = step.targetKey?.currentContext;
    if (targetContext == null) return null;

    if (Scrollable.maybeOf(targetContext) != null) {
      await Scrollable.ensureVisible(
        targetContext,
        alignment: 0.35,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
    if (!targetContext.mounted) return null;

    final box = targetContext.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    return (box.localToGlobal(Offset.zero) & box.size).inflate(6.w);
  }

  void _next() {
    if (!_bubbleVisible) return;
    HapticFeedback.selectionClick();
    if (_isLast) {
      _close();
      return;
    }
    setState(() => _index++);
    _showStep();
  }

  void _close() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      type: MaterialType.transparency,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _next,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: Listenable.merge([_move, _pulse]),
                    builder: (context, _) => CustomPaint(
                      painter: SpotlightPainter(
                        hole: _currentHole,
                        radius: AppRadius.lg,
                        scrimColor: theme.colorScheme.scrim.withValues(
                          alpha: 0.72,
                        ),
                        ringColor: theme.colorScheme.primary,
                        ringSpread: 14.w,
                        ringWidth: 2.5.w,
                        pulse: _bubbleVisible ? _pulse.value : 0,
                      ),
                    ),
                  ),
                ),
                _buildBubble(constraints.biggest),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBubble(Size screen) {
    final target = _to;
    final hasHole = target != null && !target.isEmpty;
    final gap = AppSpacing.sm;
    final sidePadding = AppSpacing.screenPadding;
    final placeAbove = hasHole && target.center.dy > screen.height / 2;

    final bubble = AnimatedSlide(
      offset: _bubbleVisible ? Offset.zero : const Offset(0, 0.06),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: _bubbleVisible ? 1 : 0,
        duration: const Duration(milliseconds: 220),
        child: AppTourBubble(
          step: _step,
          stepIndex: _index,
          stepCount: widget.steps.length,
          onNext: _next,
          onSkip: _close,
          arrowSide: !hasHole
              ? AppTourArrowSide.none
              : placeAbove
              ? AppTourArrowSide.bottom
              : AppTourArrowSide.top,
          arrowCenterX: hasHole ? target.center.dx - sidePadding : 0,
        ),
      ),
    );

    if (!hasHole) {
      return Positioned.fill(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
            child: bubble,
          ),
        ),
      );
    }

    return Positioned(
      left: sidePadding,
      right: sidePadding,
      top: placeAbove ? null : target.bottom + gap,
      bottom: placeAbove ? screen.height - target.top + gap : null,
      child: bubble,
    );
  }
}
