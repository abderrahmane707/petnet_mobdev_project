import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_validators.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Confirmation dialog for deleting the signed-in user's account.
///
/// Returns `true` when the account was deleted successfully.
class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  static Future<bool> show(BuildContext context) async {
    final deleted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const DeleteAccountDialog(),
    );
    return deleted == true;
  }

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final _formKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  bool _deleting = false;
  String? _errorText;

  @override
  void dispose() {
    _passwordCtrl.dispose();
    super.dispose();
  }

  String _localizeError(AppLocalizations l10n, ReturnResult result) {
    final code = result.code;
    if (code == 'wrong_password' || code == 'wrong_credentials') {
      return l10n.delete_account_error_wrong_password;
    }
    if (code == 'offline') {
      return l10n.delete_account_error_offline;
    }
    if (code == 'recent_login') {
      return l10n.delete_account_error_recent_login;
    }
    if (code == 'too_many_attempts') {
      return l10n.delete_account_error_too_many;
    }
    final translated = translateMessage(
      context,
      result.message,
      code: code,
    );
    return translated.isNotEmpty
        ? translated
        : l10n.delete_account_error_generic;
  }

  Future<ReturnResult> _confirmDelete() async {
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) {
      return ReturnResult.fail(l10n.login_password_required);
    }

    final authCubit = context.read<AuthCubit>();
    final navigator = Navigator.of(context);
    setState(() {
      _deleting = true;
      _errorText = null;
    });
    try {
      final result = await authCubit.deleteAccount(_passwordCtrl.text);
      if (result.state && mounted) {
        navigator.pop(true);
        return result;
      }
      final message = mounted
          ? _localizeError(l10n, result)
          : l10n.delete_account_error_generic;
      if (mounted) {
        setState(() => _errorText = message);
      }
      return ReturnResult.fail(message, code: result.code);
    } catch (_) {
      final message = l10n.delete_account_error_generic;
      if (mounted) {
        setState(() => _errorText = message);
      }
      return ReturnResult.fail(message);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      title: Text(
        l10n.delete_account_title,
        style: theme.textTheme.titleLarge,
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.delete_account_message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: l10n.login_password_label,
                hint: l10n.delete_account_password_hint,
                prefixIcon: Icons.lock_outline,
                controller: _passwordCtrl,
                isPassword: true,
                validator: (v) => validateAuthPassword(v) == 'password'
                    ? l10n.login_password_required
                    : null,
              ),
              if (_errorText != null && _errorText!.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  _errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.urgent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 16),
      actions: [
        Row(
          children: [
            Expanded(
              child: CustomButton(
                label: l10n.delete_account_cancel,
                kind: ButtonKind.secondary,
                height: 48,
                onPressed: _deleting ? null : () => Navigator.pop(context, false),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: MyProgressButton(
                label: l10n.delete_account_confirm,
                kind: ButtonKind.destructive,
                onPressed: _confirmDelete,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
