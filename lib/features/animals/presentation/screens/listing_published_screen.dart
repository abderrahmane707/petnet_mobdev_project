import 'package:flutter/material.dart';

import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/services/share_service.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'animal_details_screen.dart';

/// Page 21 - Listing published
class ListingPublishedScreen extends StatelessWidget {
  final Animal animal;
  const ListingPublishedScreen({super.key, required this.animal});

  void _backHome(BuildContext context) =>
      Navigator.popUntil(context, (route) => route.isFirst);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        onTap: (i) => navigateToTab(context, i),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/cats_published.png',
                height: 150,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.pets, size: 90, color: AppColors.primary),
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.tr_published,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.green,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.tr_now_on(animal.name),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.tr_live,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 28),
              CustomButton(
                label: AppLocalizations.of(context)!.tr_view_post,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnimalDetailsScreen(animal: animal),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CustomButton(
                label: AppLocalizations.of(context)!.share_with_friends,
                kind: ButtonKind.secondary,
                onPressed: () => shareAnimal(context, animal),
              ),
              TextButton(
                onPressed: () => _backHome(context),
                child: Text(AppLocalizations.of(context)!.tr_back_home),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
