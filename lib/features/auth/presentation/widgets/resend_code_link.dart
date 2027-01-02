import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';

class ResendCodeLink extends StatefulWidget {
  const ResendCodeLink({
    super.key,
    required this.onResend,
    this.cooldown = const Duration(seconds: 45),
  });

  final Future<bool> Function() onResend;
  final Duration cooldown;

  @override
  State<ResendCodeLink> createState() => _ResendCodeLinkState();
}

class _ResendCodeLinkState extends State<ResendCodeLink> {
  Timer? _timer;
  int _secondsLeft = 0;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _secondsLeft = widget.cooldown.inSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) timer.cancel();
      setState(() => _secondsLeft = _secondsLeft <= 1 ? 0 : _secondsLeft - 1);
    });
  }

  Future<void> _resend() async {
    setState(() => _isResending = true);
    final sent = await widget.onResend();
    if (!mounted) return;
    setState(() => _isResending = false);
    if (sent) _startCountdown();
  }

  String get _countdownLabel {
    final minutes = _secondsLeft ~/ 60;
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final canResend = _secondsLeft == 0 && !_isResending;

    return GestureDetector(
      onTap: canResend ? _resend : null,
      behavior: HitTestBehavior.opaque,
      child: Text.rich(
        TextSpan(
          text: context.l10n.authResendPrompt,
          style: TextStyle(
            fontSize: 13.5.sp,
            color: context.appColors.textSecondary,
          ),
          children: [
            TextSpan(
              text: _secondsLeft == 0
                  ? context.l10n.authResendAction
                  : context.l10n.authResendCountdown(_countdownLabel),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
