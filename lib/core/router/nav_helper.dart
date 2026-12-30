
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/config/posting_limits.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/my_animals_repository.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/free_plan_limit_sheet.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/incoming_requests_screen.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/screens/owner_profile_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/post_animal_screen.dart';
import 'package:petnet_mobdev_project/features/saved/presentation/screens/saved_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/search_screen.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/screens/shelter_profile_screen.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/screens/adopter_profile_screen.dart';

/// Returns the profile screen matching the user's role.
Widget profileScreenForRole([String? role]) {
  final selectedRole = (role ?? 'adopter').toLowerCase();

  switch (selectedRole) {
    case 'owner':
      return const OwnerProfileScreen();
    case 'shelter':
      return const ShelterProfileScreen();
    default:
      return const AdopterProfileScreen();
  }
}

/// Owners and shelters get the center Post button.
bool showPostForRole([String? role]) {
  final selectedRole = (role ?? '').toLowerCase();
  return selectedRole == 'owner' || selectedRole == 'shelter';
}

/// Opens the Post an animal page.
Future<void> navigateToPost(BuildContext context) async {
  final user = context.read<ProfileCubit>().state.user;
  final role = context.read<AuthCubit>().state.role.trim().toLowerCase();

  // Only owners and shelters can post animals.
  if (role != 'owner' && role != 'shelter') return;

  // Prevent posting before the real profile has loaded.
  if (user.id.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Your profile is still loading. Please try again.'),
      ),
    );
    return;
  }

  // Free shelters may post up to the limit; Plus removes it. The owner limit
  // is checked by PostAnimalScreen itself.
  if (role == 'shelter') {
    final hasPlus = context.read<SettingsCubit>().state.hasPlus;
    final count = await MyAnimalsRepository().countMine(user.id);
    if (!context.mounted) return;
    if (!canPost(role: role, hasPlus: hasPlus, activeCount: count)) {
      showFreePlanLimitSheet(context);
      return;
    }
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const PostAnimalScreen(),
    ),
  );
}

/// Shared bottom-nav handler for all screens.
/// Tabs: 0 Home, 1 Search, 2 Saved, 3 Requests, 4 Profile.
void navigateToTab(
  BuildContext context,
  int index, {
  int? currentIndex,
  String? role,
}) {
  if (currentIndex != null && index == currentIndex) return;

  switch (index) {
    case 0:
      if (Navigator.canPop(context)) {
        Navigator.popUntil(context, (route) => route.isFirst);
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
      return;

    case 1:
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const SearchScreen()),
        (route) => route.isFirst,
      );
      return;

    case 2:
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const SavedScreen()),
        (route) => route.isFirst,
      );
      return;

    case 3:
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
        (route) => route.isFirst,
      );
      return;

    case 4:
      final currentRole =
          role ?? context.read<AuthCubit>().state.role;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => profileScreenForRole(currentRole),
        ),
        (route) => route.isFirst,
      );
      return;
  }
}
