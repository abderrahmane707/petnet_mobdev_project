import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/my_confirmation_dialog.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/petnet_logo.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/welcome_screen.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Prompts a signed-in user to open Firebase's verification link before
/// entering the main app. Automatically re-checks every 5 seconds and when the
/// app resumes to the foreground.
class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen>
    with WidgetsBindingObserver {
  static const Duration _pollInterval = Duration(seconds: 5);
  static const int _resendCooldownSeconds = 60;

  Timer? _pollTimer;
  Timer? _cooldownTimer;
  int _cooldown = 0;
  bool _checking = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pollTimer = Timer.periodic(_pollInterval, (_) => _autoCheck());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pollTimer?.cancel();
    _cooldownTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _autoCheck();
    }
  }

  Future<void> _autoCheck() async {
    if (_checking || _navigated || !mounted) return;
    _checking = true;
    try {
      final verified = await context.read<AuthCubit>().checkVerified();
      if (verified && mounted && !_navigated) {
        await _goHome();
      }
    } finally {
      _checking = false;
    }
  }

  Future<ReturnResult> _manualCheck() async {
    final l10n = AppLocalizations.of(context)!;
    if (_navigated) return const ReturnResult.ok('');
    _checking = true;
    try {
      final verified = await context.read<AuthCubit>().checkVerified();
      if (!mounted) return const ReturnResult.ok('');
      if (verified) {
        await _goHome();
        return ReturnResult.ok(l10n.verify_email_verified);
      }
      return ReturnResult.fail(l10n.verify_email_not_yet);
    } finally {
      _checking = false;
    }
  }

  Future<void> _goHome() async {
    if (_navigated || !mounted) return;
    _navigated = true;
    _pollTimer?.cancel();
    final profileCubit = context.read<ProfileCubit>();
    final navigator = Navigator.of(context);
    await profileCubit.load();
    if (!mounted) return;
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  Future<void> _resend() async {
    if (_cooldown > 0) return;
    final authCubit = context.read<AuthCubit>();
    final languageCode = context.read<SettingsCubit>().state.language;
    final messenger = ScaffoldMessenger.of(context);

    final result = await authCubit.resendVerification(
      languageCode: languageCode,
    );
    if (!mounted) return;
    MySnackBar.showOn(messenger, result.message, isError: !result.state);
    if (result.state) {
      _startCooldown();
    }
  }

  void _startCooldown() {
    _cooldownTimer?.cancel();
    setState(() => _cooldown = _resendCooldownSeconds);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_cooldown <= 1) {
        timer.cancel();
        setState(() => _cooldown = 0);
      } else {
        setState(() => _cooldown -= 1);
      }
    });
  }

  Future<void> _signOut() async {
    final l10n = AppLocalizations.of(context)!;
    final authCubit = context.read<AuthCubit>();
    final navigator = Navigator.of(context);
    var signedOut = false;

    await MyConfirmationDialog.show(
      context,
      dialogType: 'danger',
      title: l10n.verify_email_sign_out,
      message: l10n.verify_email_sign_out_msg,
      confirmLabel: l10n.verify_email_sign_out,
      onConfirm: () async {
        final result = await authCubit.signOut();
        signedOut = result.state;
        return result;
      },
    );

    if (signedOut && mounted) {
      _navigated = true;
      _pollTimer?.cancel();
      navigator.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final email = context.watch<AuthCubit>().state.email;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const PetNetLogo(size: 24),
              const SizedBox(height: 48),
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(
                  Icons.mark_email_unread_outlined,
                  size: 40,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.verify_email_title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                l10n.verify_email_subtitle(email),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsetsDirectional.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      size: 18,
                      color: AppColors.brown,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.verify_email_spam_hint,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              MyProgressButton(
                label: l10n.verify_email_check_button,
                onPressed: _manualCheck,
              ),
              const SizedBox(height: 12),
              CustomButton(
                kind: ButtonKind.secondary,
                label: _cooldown > 0
                    ? l10n.verify_email_resend_cooldown(_cooldown)
                    : l10n.verify_email_resend_button,
                onPressed: _cooldown > 0 ? null : _resend,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _signOut,
                child: Text(l10n.verify_email_sign_out),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
