import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/petnet_logo.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_state.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          final auth = context.read<AuthCubit>();
          final profile = context.read<ProfileCubit>();
          final navigator = Navigator.of(context);
          if (auth.state.status == AuthStatus.loading) {
            await auth.restoreSession();
          }
          final signedIn = auth.state.isSignedIn;
          if (signedIn) {
            await profile.load();
          }
          if (!context.mounted) return;
          navigator.pushReplacement(
            MaterialPageRoute(
              builder: (_) =>
                  signedIn ? const HomeScreen() : const WelcomeScreen(),
            ),
          );
        },
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: 64,
                right: 48,
                child: Icon(Icons.auto_awesome,
                    size: 28, color: AppColors.green.withValues(alpha: 0.7)),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 48, 24, 72),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height: 130,
                        errorBuilder: (_, _, _) => const Icon(Icons.pets,
                            size: 90, color: AppColors.primary),
                      ),
                      const SizedBox(height: 16),
                      const PetNetLogo(size: 44, showIcon: false),
                      const SizedBox(height: 24),
                      Text(
                        'One Network,\nCountless Second Chances',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.pets, size: 16, color: AppColors.brown),
                    const SizedBox(width: 8),
                    Text('Tap anywhere to continue',
                        style: theme.textTheme.labelMedium),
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