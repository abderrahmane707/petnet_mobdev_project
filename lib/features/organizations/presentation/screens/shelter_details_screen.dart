import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/services/external_launcher.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/chat_screen.dart';

/// Page 11 - Shelter profile (public view from Animal details & Community directory)
class ShelterDetailsScreen extends StatelessWidget {
  final Organization organization;

  const ShelterDetailsScreen({
    super.key,
    required this.organization,
  });

  String get _verifiedLabel => switch (organization.kind) {
        OrganizationKind.shelter => 'Verified shelter',
        OrganizationKind.vet => 'Verified vet',
        OrganizationKind.petStore => 'Verified store',
      };

  String get _messageLabel => switch (organization.kind) {
        OrganizationKind.shelter => 'Message shelter',
        OrganizationKind.vet => 'Message clinic',
        OrganizationKind.petStore => 'Message store',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final allAnimals = context.watch<AnimalsCubit>().state.animals;
    final careAnimals = allAnimals
        .where(
          (a) =>
              a.shelterName.toLowerCase() == organization.name.toLowerCase(),
        )
        .toList();
    final listingCount = organization.animalsCount > 0
        ? organization.animalsCount
        : careAnimals.length;

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: -1),
        onPost: () => navigateToPost(context),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dark brown banner with overlapping initials badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: topInset + 108,
                  width: double.infinity,
                  color: AppColors.brown,
                  padding: EdgeInsets.fromLTRB(20, topInset + 12, 20, 16),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: RoundIconButton(
                          icon: Icons.chevron_left,
                          onTap: () => Navigator.maybePop(context),
                        ),
                      ),
                      Positioned(
                        right: -4,
                        top: -6,
                        child: Icon(
                          Icons.pets,
                          size: 86,
                          color: AppColors.white.withValues(alpha: 0.08),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: -38,
                  child: Container(
                    width: 76,
                    height: 76,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(
                        color: AppColors.background,
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      organization.initials,
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + verified badge
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          organization.name,
                          style: theme.textTheme.headlineSmall,
                        ),
                      ),
                      if (organization.isVerified) ...[
                        const SizedBox(width: 8),
                        StatusBadge(
                          BadgeKind.available,
                          label: _verifiedLabel,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          organization.location,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Phone + Hours cards
                  Row(
                    children: [
                      Expanded(
                        child: _InfoCard(
                          label: 'Phone',
                          value: organization.phone,
                          onTap: () async {
                            final result =
                                await callNumber(organization.phone);
                            if (!result.state && context.mounted) {
                              MySnackBar.error(context, result.message);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _InfoCard(
                          label: 'Hours',
                          value: organization.hours,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Message shelter CTA + WhatsApp icon button
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: _messageLabel,
                          icon: Icons.chat_bubble_outline,
                          onPressed: () async {
                            final navigator = Navigator.of(context);
                            final linkedAnimal = careAnimals.isNotEmpty
                                ? careAnimals.first
                                : null;
                            final thread = await context
                                .read<MessagesCubit>()
                                .resolveThreadForRecipient(
                                  organization.name,
                                  avatar: linkedAnimal?.image ??
                                      'assets/images/profile.png',
                                );
                            if (!context.mounted) return;
                            navigator.push(
                              MaterialPageRoute(
                                builder: (_) => ChatScreen(
                                  thread: thread,
                                  animal: linkedAnimal,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Material(
                        color: AppColors.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          side: const BorderSide(color: AppColors.border),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          onTap: () async {
                            final result =
                                await openWhatsApp(organization.phone);
                            if (!result.state && context.mounted) {
                              MySnackBar.error(context, result.message);
                            }
                          },
                          child: const SizedBox(
                            width: 52,
                            height: 52,
                            child: Icon(
                              Icons.chat_outlined,
                              color: AppColors.green,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // About us
                  Text('About us', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    organization.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  if (organization.kind == OrganizationKind.shelter ||
                      careAnimals.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Animals in our care',
                            style: theme.textTheme.titleLarge,
                          ),
                        ),
                        Text(
                          '$listingCount ${listingCount == 1 ? 'listing' : 'listings'}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (careAnimals.isEmpty)
                      Text(
                        'No animals listed right now.',
                        style: theme.textTheme.bodySmall,
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: careAnimals.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent: 236,
                        ),
                        itemBuilder: (_, i) => AnimalCard(
                          animal: careAnimals[i],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AnimalDetailsScreen(
                                animal: careAnimals[i],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _InfoCard({
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelSmall),
          const SizedBox(height: 3),
          Text(
            value,
            style: theme.textTheme.titleSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
    if (onTap == null) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: card,
    );
  }
}
