import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_radius.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/theme/app_theme_extension.dart';
import 'app_field_label.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.hintText,
    this.label,
    this.icon,
    this.controller,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.obscure = false,
    this.clearable = false,
    this.maxLines = 1,
    this.maxLength,
    this.errorText,
    this.onChanged,
    this.onSubmitted,
    this.autofillHints,
  });

  final String hintText;
  final String? label;
  final IconData? icon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscure;
  final bool clearable;
  final int maxLines;
  final int? maxLength;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final TextEditingController _controller;
  late final bool _ownsController;
  final FocusNode _focusNode = FocusNode();
  late bool _obscured = widget.obscure;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_rebuild);
    _focusNode.addListener(_rebuild);
  }

  @override
  void dispose() {
    _controller.removeListener(_rebuild);
    _focusNode.removeListener(_rebuild);
    _focusNode.dispose();
    if (_ownsController) _controller.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.label;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) AppFieldLabel(label),
        _buildField(context),
        if (widget.errorText != null) _buildError(context),
      ],
    );
  }

  Widget _buildField(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final focused = _focusNode.hasFocus;
    final hasError = widget.errorText != null;
    final accent = hasError
        ? theme.colorScheme.error
        : theme.colorScheme.primary;
    final borderColor = focused || hasError ? accent : appColors.border;
    final iconColor = focused ? accent : appColors.textTertiary;
    final multiline = widget.maxLines > 1;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: focused ? theme.colorScheme.surface : appColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: borderColor, width: focused ? 1.5 : 1),
      ),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          if (widget.icon != null) ...[
            Padding(
              padding: EdgeInsets.only(top: multiline ? 14.h : 0),
              child: Icon(widget.icon, size: 18.sp, color: iconColor),
            ),
            SizedBox(width: 10.w),
          ],
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              keyboardType: multiline
                  ? TextInputType.multiline
                  : widget.keyboardType,
              textInputAction: widget.textInputAction,
              textCapitalization: widget.textCapitalization,
              inputFormatters: widget.inputFormatters,
              obscureText: _obscured,
              maxLines: _obscured ? 1 : widget.maxLines,
              minLines: multiline ? widget.maxLines : null,
              maxLength: widget.maxLength,
              autofillHints: widget.autofillHints,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              style: AppTextStyles.body(theme.colorScheme.onSurface),
              cursorColor: theme.colorScheme.primary,
              decoration: InputDecoration(
                isCollapsed: true,
                counterText: '',
                contentPadding: EdgeInsets.symmetric(vertical: 15.h),
                border: InputBorder.none,
                hintText: widget.hintText,
                hintStyle: AppTextStyles.body(appColors.textTertiary),
              ),
            ),
          ),
          _buildSuffix(appColors.textTertiary),
        ],
      ),
    );
  }

  Widget _buildSuffix(Color color) {
    if (widget.obscure) {
      return _SuffixButton(
        icon: _obscured
            ? Icons.visibility_outlined
            : Icons.visibility_off_outlined,
        color: color,
        onTap: () => setState(() => _obscured = !_obscured),
      );
    }
    if (widget.clearable && _controller.text.isNotEmpty) {
      return _SuffixButton(
        icon: Icons.close_rounded,
        color: color,
        onTap: _clear,
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildError(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 4.w, top: 4.h),
      child: Text(
        widget.errorText!,
        style: AppTextStyles.metadata(Theme.of(context).colorScheme.error),
      ),
    );
  }
}

class _SuffixButton extends StatelessWidget {
  const _SuffixButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: Icon(icon, size: 18.sp, color: color),
      ),
    );
  }
}
