import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/widgets/petnet_logo.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'signup_screen.dart';
import 'verify_email_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<ReturnResult> _signIn() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_submitted) setState(() => _submitted = true);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return ReturnResult.fail(l10n.login_fix_fields);
    }

    final authCubit = context.read<AuthCubit>();
    final profileCubit = context.read<ProfileCubit>();
    final navigator = Navigator.of(context);

    final result = await authCubit.signIn(
      email: _emailCtrl.text,
      password: _passwordCtrl.text,
    );

    if (result.state && mounted) {
      if (authCubit.state.needsVerification) {
        navigator.pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const VerifyEmailScreen()),
          (route) => false,
        );
        return result;
      }
      await profileCubit.load();
      if (!mounted) return result;
      navigator.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    }
    return result;
  }

  Future<void> _showResetSheet() async {
    final resetCtrl = TextEditingController(text: _emailCtrl.text.trim());
    final resetFormKey = GlobalKey<FormState>();
    final authCubit = context.read<AuthCubit>();
    final languageCode = context.read<SettingsCubit>().state.language;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        final l10n = AppLocalizations.of(sheetContext)!;
        final theme = Theme.of(sheetContext);
        final bottomInset = MediaQuery.viewInsetsOf(sheetContext).bottom;

        return SafeArea(
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              24,
              16,
              24,
              24 + bottomInset,
            ),
            child: Form(
              key: resetFormKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.reset_password_title,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.reset_password_subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: l10n.login_email_label,
                    hint: l10n.login_email_hint,
                    prefixIcon: Icons.mail_outline,
                    controller: resetCtrl,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      final text = v?.trim() ?? '';
                      if (text.isEmpty) return l10n.login_email_required;
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(text)) {
                        return l10n.login_email_invalid;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  MyProgressButton(
                    label: l10n.reset_password_button,
                    onPressed: () async {
                      if (!(resetFormKey.currentState?.validate() ?? false)) {
                        return ReturnResult.fail(l10n.login_email_invalid);
                      }
                      final result = await authCubit.sendPasswordReset(
                        resetCtrl.text,
                        languageCode: languageCode,
                      );
                      if (result.state && sheetContext.mounted) {
                        Navigator.pop(sheetContext);
                      }
                      return result.state
                          ? ReturnResult.ok(l10n.reset_password_generic_sent)
                          : result;
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    resetCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
          child: Form(
            key: _formKey,
            autovalidateMode: _submitted
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              children: [
                const PetNetLogo(size: 24),
                const SizedBox(height: 56),
                Text(l10n.login_title, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 6),
                Text(
                  l10n.login_subtitle,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 32),
                CustomTextField(
                  label: l10n.login_email_label,
                  hint: l10n.login_email_hint,
                  prefixIcon: Icons.mail_outline,
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    final text = v?.trim() ?? '';
                    if (text.isEmpty) return l10n.login_email_required;
                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(text)) {
                      return l10n.login_email_invalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: l10n.login_password_label,
                  hint: l10n.login_password_hint,
                  prefixIcon: Icons.lock_outline,
                  controller: _passwordCtrl,
                  isPassword: true,
                  validator: (v) => (v == null || v.isEmpty)
                      ? l10n.login_password_required
                      : null,
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: _showResetSheet,
                    child: Text(l10n.login_forgot_password),
                  ),
                ),
                const SizedBox(height: 8),
                MyProgressButton(
                  label: l10n.login_sign_in_button,
                  onPressed: _signIn,
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l10n.login_new_to_petnet,
                      style: theme.textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignupScreen()),
                      ),
                      child: Text(l10n.login_create_account_link),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}