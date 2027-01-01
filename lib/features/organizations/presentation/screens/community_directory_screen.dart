import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/router/chat_launcher.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/services/external_launcher.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';
import 'package:petnet_mobdev_project/features/organizations/logic/directory_cubit.dart';
import 'package:petnet_mobdev_project/features/organizations/logic/directory_state.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'shelter_details_screen.dart';

/// Page 10 - Community directory (reads strictly from local SQLite
/// `organizations`, kept fresh by `DirectorySync`).
class CommunityDirectoryScreen extends StatefulWidget {
  const CommunityDirectoryScreen({super.key});

  @override
  State<CommunityDirectoryScreen> createState() =>
      _CommunityDirectoryScreenState();
}

class _CommunityDirectoryScreenState extends State<CommunityDirectoryScreen> {
  final _searchCtrl = TextEditingController();
  OrganizationKind _selectedKind = OrganizationKind.shelter;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() {
      if (_searchCtrl.text != _query) {
        setState(() => _query = _searchCtrl.text);
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<DirectoryCubit>().load();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Organization> _filter(List<Organization> organizations) {
    final q = _query.trim().toLowerCase();
    return organizations.where((org) {
      if (org.kind != _selectedKind) return false;
      if (q.isEmpty) return true;
      return '${org.name} ${org.location} ${org.subtitle}'
          .toLowerCase()
          .contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final tabs = [
      (OrganizationKind.shelter, l10n.directory_tab_shelters),
      (OrganizationKind.vet, l10n.directory_tab_vets),
      (OrganizationKind.petStore, l10n.directory_tab_pet_stores),
    ];

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: -1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 0),
              child: Row(
                children: [
                  if (Navigator.canPop(context))
                    RoundIconButton(
                      icon: Icons.chevron_left,
                      onTap: () => Navigator.maybePop(context),
                    )
                  else
                    const SizedBox(width: 44),
                  Expanded(
                    child: Text(
                      l10n.directory_title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Search bar
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
              child: CustomTextField(
                hint: l10n.directory_search_hint,
                prefixIcon: Icons.search,
                controller: _searchCtrl,
              ),
            ),
            const SizedBox(height: 14),

            // Segmented tabs: Shelters | Vets | Pet stores
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDim,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    for (final tab in tabs)
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => setState(() => _selectedKind = tab.$1),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedKind == tab.$1
                                  ? AppColors.surface
                                  : Colors.transparent,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.sm),
                              boxShadow: _selectedKind == tab.$1
                                  ? [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.06),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Text(
                              tab.$2,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: _selectedKind == tab.$1
                                    ? AppColors.brown
                                    : AppColors.textSecondary,
                                fontWeight: _selectedKind == tab.$1
                                    ? FontWeight.w800
                                    : FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // List + trusted community banner
            Expanded(
              child: BlocBuilder<DirectoryCubit, DirectoryState>(
                builder: (context, state) {
                  if (state.status == DirectoryStatus.loading &&
                      state.organizations.isEmpty) {
                    return const LoadingStateView();
                  }

                  if (state.status == DirectoryStatus.error &&
                      state.organizations.isEmpty) {
                    return ErrorStateView(
                      message: state.message.isEmpty
                          ? l10n.directory_load_error
                          : translateMessage(context, state.message),
                      retryLabel: l10n.messages_retry,
                      onRetry: () => context.read<DirectoryCubit>().load(),
                    );
                  }

                  final entries = _filter(state.organizations);
                  return ListView(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
                    children: [
                      if (entries.isEmpty)
                        EmptyStateView(
                          icon: Icons.storefront_outlined,
                          title: l10n.directory_empty,
                        )
                      else
                        for (final org in entries) ...[
                          _OrganizationCard(
                            org: org,
                            verifiedLabel: l10n.directory_verified,
                          ),
                          const SizedBox(height: 12),
                        ],
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsetsDirectional.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.trustBox,
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(color: AppColors.greenBorder),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.verified_user_outlined,
                              color: AppColors.green,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.directory_trusted_title,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.directory_trusted_subtitle,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrganizationCard extends StatelessWidget {
  final Organization org;
  final String verifiedLabel;

  const _OrganizationCard({
    required this.org,
    required this.verifiedLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final hasPhone = org.phone.trim().isNotEmpty;
    final canChat = org.kind == OrganizationKind.shelter && org.hasAccount;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ShelterDetailsScreen(
            organization: org,
            ownerId: org.ownerUid,
          ),
        ),
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: AlignmentDirectional.center,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Text(
                org.initials,
                style: theme.textTheme.titleLarge,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    org.name,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (org.location.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 13,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            org.location,
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (org.isVerified) ...[
                    const SizedBox(height: 6),
                    StatusBadge(BadgeKind.available, label: verifiedLabel),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ActionIcon(
                  icon: Icons.phone_outlined,
                  onTap: () async {
                    if (!hasPhone) {
                      MySnackBar.error(context, l10n.directory_no_phone);
                      return;
                    }
                    final result = await callNumber(org.phone);
                    if (!result.state && context.mounted) {
                      MySnackBar.error(context, result.message);
                    }
                  },
                ),
                const SizedBox(height: 8),
                _ActionIcon(
                  icon: Icons.chat_outlined,
                  color: AppColors.green,
                  onTap: () async {
                    if (!hasPhone) {
                      MySnackBar.error(context, l10n.directory_no_phone);
                      return;
                    }
                    final result = await openWhatsApp(org.phone);
                    if (!result.state && context.mounted) {
                      MySnackBar.error(context, result.message);
                    }
                  },
                ),
                if (canChat) ...[
                  const SizedBox(height: 8),
                  _ActionIcon(
                    icon: Icons.chat_bubble_outline,
                    onTap: () => openChatWith(
                      context,
                      peerUid: org.ownerUid!.trim(),
                      peerName: org.name,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  const _ActionIcon({
    required this.icon,
    required this.onTap,
    this.color = AppColors.brown,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: onTap,
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(icon, size: 17, color: color),
        ),
      ),
    );
  }
}
