import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/router/chat_launcher.dart';
import 'package:petnet_mobdev_project/core/services/external_launcher.dart';
import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Page 11 - Shelter profile (public view from Animal details & Community directory)
class ShelterDetailsScreen extends StatelessWidget {
  final Organization organization;

  /// Set when the page is opened from an animal: loads the poster's profile.
  final String? ownerId;

  const ShelterDetailsScreen({
    super.key,
    required this.organization,
    this.ownerId,
  });

  String _verifiedLabel(AppLocalizations l10n) => switch (organization.kind) {
        OrganizationKind.shelter => l10n.shelter_verified_shelter,
        OrganizationKind.vet => l10n.shelter_verified_vet,
        OrganizationKind.petStore => l10n.shelter_verified_store,
      };

  String _messageLabel(AppLocalizations l10n) => switch (organization.kind) {
        OrganizationKind.shelter => l10n.shelter_message_shelter,
        OrganizationKind.vet => l10n.shelter_message_clinic,
        OrganizationKind.petStore => l10n.shelter_message_store,
      };

  @override
  Widget build(BuildContext context) {
    final effectiveOwnerId = ownerId?.trim().isNotEmpty == true
        ? ownerId!.trim()
        : organization.ownerUid?.trim();
    return _OwnerDoc(ownerId: effectiveOwnerId, builder: _page);
  }

  Widget _page(BuildContext context, Map<String, dynamic>? data) {
    final effectiveOwnerId = ownerId?.trim().isNotEmpty == true
        ? ownerId!.trim()
        : (organization.ownerUid?.trim() ?? '');
    // Use the account only if it is the one named on the page (demo animals
    // belong to the account that seeded them, not to the shelter shown).
    final orgName = (data?[CloudPaths.orgName] as String?) ?? '';
    final shown = data?[CloudPaths.role] == 'shelter' && orgName.isNotEmpty
        ? orgName
        : (data?[CloudPaths.name] as String?) ?? '';
    final user = shown.toLowerCase() == organization.name.toLowerCase()
        ? data
        : null;
    final avatar = user?[CloudPaths.avatar];
    final about = user == null
        ? organization.description
        : (user[CloudPaths.about] as String?)?.trim() ?? '';
    final phone = user == null
        ? organization.phone
        : (user[CloudPaths.contactPhone] as String?)?.trim() ?? '';
    final location = (user?[CloudPaths.wilaya] as String?) ?? organization.location;
    final verified = user == null
        ? organization.isVerified
        : user[CloudPaths.verified] == true;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final topInset = MediaQuery.paddingOf(context).top;
    final animalsState = context.watch<AnimalsCubit>().state;
    final allAnimals = animalsState.listed;
    final careAnimals = allAnimals
        .where(
          (a) => effectiveOwnerId.isNotEmpty
              ? a.ownerId == effectiveOwnerId
              : a.shelterName.toLowerCase() == organization.name.toLowerCase(),
        )
        .toList();
    final listingCount = user == null && organization.animalsCount > 0
        ? organization.animalsCount
        : careAnimals.length;
    final canChat = organization.kind == OrganizationKind.shelter &&
        effectiveOwnerId.isNotEmpty;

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
                  padding: EdgeInsetsDirectional.fromSTEB(
                    20,
                    topInset + 12,
                    20,
                    16,
                  ),
                  child: Stack(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: RoundIconButton(
                          icon: Icons.chevron_left,
                          onTap: () => Navigator.maybePop(context),
                        ),
                      ),
                      PositionedDirectional(
                        end: -4,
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
                PositionedDirectional(
                  start: 20,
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
                    child: avatar is Blob
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                            child: Image.memory(
                              avatar.bytes,
                              width: 68,
                              height: 68,
                              fit: BoxFit.cover,
                              gaplessPlayback: true,
                            ),
                          )
                        : Text(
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
                      if (verified) ...[
                        const SizedBox(width: 8),
                        StatusBadge(
                          BadgeKind.available,
                          label: _verifiedLabel(l10n),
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
                          location,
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
                          label: l10n.shelter_phone,
                          value:
                              phone.isEmpty ? l10n.shelter_not_shared : phone,
                          onTap: () async {
                            if (phone.isEmpty) return;
                            final result = await callNumber(phone);
                            if (!result.state && context.mounted) {
                              MySnackBar.error(context, result.message);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _InfoCard(
                          label: l10n.shelter_hours,
                          value: user == null
                              ? organization.hours
                              : l10n.shelter_not_set,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Message shelter CTA + WhatsApp icon button
                  Row(
                    children: [
                      if (canChat) ...[
                        Expanded(
                          child: CustomButton(
                            label: _messageLabel(l10n),
                            icon: Icons.chat_bubble_outline,
                            onPressed: () {
                              final linkedAnimal = careAnimals.isNotEmpty
                                  ? careAnimals.first
                                  : null;
                              openChatWith(
                                context,
                                peerUid: effectiveOwnerId,
                                peerName: organization.name,
                                animal: linkedAnimal,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Material(
                        color: AppColors.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          side: const BorderSide(color: AppColors.border),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          onTap: () async {
                            if (phone.isEmpty) return;
                            final result = await openWhatsApp(phone);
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
                  Text(l10n.shelter_about_us, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    about.isEmpty ? l10n.shelter_no_description : about,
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
                            l10n.shelter_animals_in_care,
                            style: theme.textTheme.titleLarge,
                          ),
                        ),
                        Text(
                          l10n.shelter_listings_count(listingCount),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (animalsState.status == AnimalsStatus.loading &&
                        animalsState.animals.isEmpty)
                      const LoadingStateView()
                    else if (animalsState.status == AnimalsStatus.error &&
                        animalsState.animals.isEmpty)
                      ErrorStateView(
                        message: animalsState.message.isEmpty
                            ? l10n.animals_load_error
                            : translateMessage(context, animalsState.message),
                        retryLabel: l10n.home_retry_button,
                        onRetry: () => context.read<AnimalsCubit>().load(),
                      )
                    else if (careAnimals.isEmpty)
                      EmptyStateView(
                        icon: Icons.pets,
                        title: l10n.shelter_no_animals,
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

/// Reads `users/{ownerId}` once; passes null while loading or offline.
class _OwnerDoc extends StatefulWidget {
  const _OwnerDoc({required this.ownerId, required this.builder});

  final String? ownerId;
  final Widget Function(BuildContext, Map<String, dynamic>?) builder;

  @override
  State<_OwnerDoc> createState() => _OwnerDocState();
}

class _OwnerDocState extends State<_OwnerDoc> {
  late final Future<Map<String, dynamic>?> _data = _load();

  Future<Map<String, dynamic>?> _load() async {
    final id = widget.ownerId;
    if (id == null || id.isEmpty) return null;
    try {
      final doc = await FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .doc(id)
          .get();
      return doc.data();
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: _data,
      builder: (context, snapshot) => widget.builder(context, snapshot.data),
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