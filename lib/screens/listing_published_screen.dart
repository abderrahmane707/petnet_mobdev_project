import 'package:flutter/material.dart';
import '../data/dummy_animals.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/coming_soon.dart';
import '../widgets/custom_button.dart';
import '../widgets/nav_helper.dart';
import 'animal_details_screen.dart';

/// Page 21 - Listing published
class ListingPublishedScreen extends StatelessWidget {
  final String animalName;
  const ListingPublishedScreen({super.key, this.animalName = 'Rami'});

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
                errorBuilder: (_, __, ___) => const Icon(Icons.pets,
                    size: 90, color: AppColors.primary),
              ),
              const SizedBox(height: 16),
              Text(
                'LISTING PUBLISHED',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.green,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$animalName is now on PetNet!',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Your post is live. We hope the perfect family finds them very soon.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 28),
              CustomButton(
                label: 'View post',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnimalDetailsScreen(
                      animal: findAnimal(animalName),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CustomButton(
                label: 'Share with friends',
                kind: ButtonKind.secondary,
                onPressed: () => comingSoon(context, 'Share'),
              ),
              TextButton(
                onPressed: () => _backHome(context),
                child: const Text('Back to home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}