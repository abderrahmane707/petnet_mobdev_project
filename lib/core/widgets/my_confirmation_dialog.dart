import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:flutter/material.dart';
import 'custom_button.dart';

import '../utils/return_result.dart';
import 'my_progress_button.dart';

class MyConfirmationDialog extends StatelessWidget {
  final String dialogType;
  final String title;
  final String message;
  final Future<ReturnResult> Function() onConfirm;
  final VoidCallback? onClose;
  final String confirmLabel;
  final String cancelLabel;

  const MyConfirmationDialog({
    super.key,
    this.dialogType = 'confirm',
    required this.title,
    required this.message,
    required this.onConfirm,
    this.onClose,
    this.confirmLabel = 'Confirm',
    this.cancelLabel = 'Cancel',
  });

  static Future<void> show(
    BuildContext context, {
    String dialogType = 'confirm',
    required String title,
    required String message,
    required Future<ReturnResult> Function() onConfirm,
    VoidCallback? onClose,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => MyConfirmationDialog(
        dialogType: dialogType,
        title: title,
        message: message,
        onConfirm: onConfirm,
        onClose: onClose,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
      ),
    );
  }

  bool get _isDanger => dialogType == 'delete' || dialogType == 'danger';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent =
        _isDanger ? const Color(0xFFB3402A) : theme.colorScheme.primary;
    final icon = switch (dialogType) {
      'delete' => Icons.delete_outline,
      'danger' => Icons.warning_amber_rounded,
      _ => Icons.help_outline,
    };

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: accent, size: 26),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: translateMessage(context, cancelLabel),
                    kind: ButtonKind.secondary,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onClose?.call();
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MyProgressButton(
                    label: translateMessage(context, confirmLabel),
                    kind: _isDanger
                        ? ButtonKind.destructive
                        : ButtonKind.primary,
                    onPressed: () async {
                      final result = await onConfirm();
                      if (result.state && context.mounted) {
                        Navigator.of(context).pop();
                      }
                      return result;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}