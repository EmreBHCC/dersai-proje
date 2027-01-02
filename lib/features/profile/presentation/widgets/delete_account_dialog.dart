import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../providers/account_deletion_provider.dart';

class DeleteAccountDialog extends ConsumerStatefulWidget {
  const DeleteAccountDialog({super.key});

  static Future<bool> show(BuildContext context) async {
    final deleted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const DeleteAccountDialog(),
    );
    return deleted ?? false;
  }

  @override
  ConsumerState<DeleteAccountDialog> createState() =>
      _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends ConsumerState<DeleteAccountDialog> {
  static const List<String> _consequences = [
    'Hesap bilgilerin, notların, derslerin ve sınavların sunucudan kalıcı '
        'olarak silinir.',
    'Bu cihazdaki bilgi kartların, odak istatistiklerin ve ayarların '
        'temizlenir.',
    'Bu işlem geri alınamaz.',
  ];

  bool _isDeleting = false;
  String? _errorMessage;

  Future<void> _delete() async {
    setState(() {
      _isDeleting = true;
      _errorMessage = null;
    });
    try {
      await ref.read(accountDeletionProvider).deleteAccount();
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isDeleting = false;
        _errorMessage = describeError(error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final errorColor = theme.colorScheme.error;
    final errorMessage = _errorMessage;

    return AlertDialog(
      title: const Text('Hesabını sil'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final consequence in _consequences)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                consequence,
                style: AppTextStyles.body(
                  appColors.textSecondary,
                ).copyWith(height: 1.45),
              ),
            ),
          if (errorMessage != null)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.xs),
              child: Text(
                errorMessage,
                style: AppTextStyles.metadata(errorColor),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _isDeleting ? null : () => Navigator.of(context).pop(),
          child: const Text('Vazgeç'),
        ),
        TextButton(
          onPressed: _isDeleting ? null : _delete,
          style: TextButton.styleFrom(foregroundColor: errorColor),
          child: _isDeleting
              ? SizedBox(
                  width: 18.w,
                  height: 18.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: errorColor,
                  ),
                )
              : const Text('Hesabı Sil'),
        ),
      ],
    );
  }
}
