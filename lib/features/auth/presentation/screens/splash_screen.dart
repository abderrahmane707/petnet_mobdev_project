import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/petnet_logo.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_state.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Duration _minVisible = Duration(milliseconds: 1200);
  static const Duration _authTimeout = Duration(seconds: 3);

  bool _navigated = false;
  bool _allowTapToWelcome = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final auth = context.read<AuthCubit>();
    final profile = context.read<ProfileCubit>();
    final minDelay = Future<void>.delayed(_minVisible);

    var timedOut = false;
    if (auth.state.status == AuthStatus.loading) {
      try {
        await auth.stream
            .firstWhere((s) => s.status != AuthStatus.loading)
            .timeout(_authTimeout);
      } on TimeoutException {
        timedOut = true;
      } catch (_) {
        timedOut = true;
      }
    }

    await minDelay;
    if (!mounted || _navigated) return;

    if (timedOut) {
      _replaceAll(const WelcomeScreen());
      return;
    }

    final state = auth.state;
    if (state.isSignedIn && state.needsVerification) {
      _replaceAll(const VerifyEmailScreen());
      return;
    }
    if (state.isSignedIn) {
      await profile.load();
      if (!mounted || _navigated) return;
      _replaceAll(const HomeScreen());
      return;
    }

    // Signed out: keep the "tap anywhere to continue" behavior to Welcome.
    setState(() => _allowTapToWelcome = true);
  }

  void _replaceAll(Widget screen) {
    if (_navigated || !mounted) return;
    _navigated = true;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => screen),
      (route) => false,
    );
  }

  void _onTap() {
    if (!_allowTapToWelcome || _navigated) return;
    _replaceAll(const WelcomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _onTap,
        child: SafeArea(
          child: Stack(
            children: [
              PositionedDirectional(
                top: 64,
                end: 48,
                child: Icon(
                  Icons.auto_awesome,
                  size: 28,
                  color: AppColors.green.withValues(alpha: 0.7),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 48, 24, 72),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height: 130,
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.pets,
                          size: 90,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const PetNetLogo(size: 44, showIcon: false),
                      const SizedBox(height: 24),
                      Text(
                        l10n.splash_tagline,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                start: 0,
                end: 0,
                bottom: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.pets, size: 16, color: AppColors.brown),
                    const SizedBox(width: 8),
                    Text(
                      l10n.splash_tap_to_continue,
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
