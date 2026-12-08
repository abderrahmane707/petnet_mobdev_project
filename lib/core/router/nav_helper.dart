import 'package:flutter/material.dart';

import 'package:petnet_mobdev_project/core/database/mock_data.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/free_plan_limit_sheet.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/incoming_requests_screen.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/screens/owner_profile_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/post_animal_screen.dart';
import 'package:petnet_mobdev_project/features/saved/presentation/screens/saved_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/search_screen.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/screens/shelter_profile_screen.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/screens/adopter_profile_screen.dart';

/// Returns the profile screen matching [role] (defaults to [selectedUserRole]).
Widget profileScreenForRole([String? role]) {
  switch ((role ?? selectedUserRole).toLowerCase()) {
    case 'owner':
      return const OwnerProfileScreen();
    case 'shelter':
      return const ShelterProfileScreen();
    default:
      return const AdopterProfileScreen();
  }
}

/// Owners and shelters get the center Post button in the bottom bar.
bool showPostForRole([String? role]) {
  final r = (role ?? selectedUserRole).toLowerCase();
  return r == 'owner' || r == 'shelter';
}

/// Opens the Post an animal page (page 20).
void navigateToPost(BuildContext context) {
  if (selectedUserRole.toLowerCase() == 'shelter' && !shelterHasPlus) {
    showFreePlanLimitSheet(context);
    return;
  }
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const PostAnimalScreen()),
  );
}

/// Shared bottom-nav handler for all screens.
/// Tabs: 0 Home, 1 Search, 2 Saved (SavedScreen), 3 Requests, 4 Profile.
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
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => profileScreenForRole(role)),
        (route) => route.isFirst,
      );
      return;
  }
}
