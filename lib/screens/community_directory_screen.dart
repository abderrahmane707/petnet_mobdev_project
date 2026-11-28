import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/coming_soon.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/nav_helper.dart';
import '../widgets/round_icon_button.dart';
import '../widgets/status_badge.dart';

enum _OrgKind { shelter, vet, petStore }

class _OrgEntry {
  final String name;
  final String initials;
  final String subtitle;
  final String phone;
  final _OrgKind kind;

  const _OrgEntry({
    required this.name,
    required this.initials,
    required this.subtitle,
    required this.phone,
    required this.kind,
  });
}

/// Page 10 - Community directory
class CommunityDirectoryScreen extends StatefulWidget {
  const CommunityDirectoryScreen({super.key});

  @override
  State<CommunityDirectoryScreen> createState() =>
      _CommunityDirectoryScreenState();
}

class _CommunityDirectoryScreenState extends State<CommunityDirectoryScreen> {
  static const _tabs = [
    (_OrgKind.shelter, 'Shelters'),
    (_OrgKind.vet, 'Vets'),
    (_OrgKind.petStore, 'Pet stores'),
  ];

  static const _otherOrgs = <_OrgEntry>[
    _OrgEntry(
      name: 'Cabinet Dr. Amel',
      initials: 'DA',
      subtitle: 'Alger Centre · 4 km',
      phone: '0552000001',
      kind: _OrgKind.vet,
    ),
    _OrgEntry(
      name: 'Clinique Vétérinaire El Biar',
      initials: 'CV',
      subtitle: 'El Biar · 2.8 km',
      phone: '0552000002',
      kind: _OrgKind.vet,
    ),
    _OrgEntry(
      name: 'PetShop Hydra',
      initials: 'PH',
      subtitle: 'Hydra, Alger · 5 km',
      phone: '0553000001',
      kind: _OrgKind.petStore,
    ),
    _OrgEntry(
      name: 'Animalia Oran',
      initials: 'AO',
      subtitle: 'Oran · 7 km',
      phone: '0553000002',
      kind: _OrgKind.petStore,
    ),
  ];

  final _searchCtrl = TextEditingController();
  _OrgKind _selectedKind = _OrgKind.shelter;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() {
      if (_searchCtrl.text != _query) {
        setState(() => _query = _searchCtrl.text);
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _initialsFor(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return 'PN';
    if (words.length == 1) {
      return words.first.substring(0, words.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${words[0][0]}${words[1][0]}'.toUpperCase();
  }

  List<_OrgEntry> get _entries {
    // Reuse teammate's kMockShelters read-only for the Shelters tab.
    final shelters = kMockShelters.map(
      (s) => _OrgEntry(
        name: s.name,
        initials: _initialsFor(s.name),
        subtitle: '${s.location} · ${s.animalsCount} animals',
        phone: s.phone,
        kind: _OrgKind.shelter,
      ),
    );
    final all = [...shelters, ..._otherOrgs];
    final q = _query.trim().toLowerCase();

    return all.where((org) {
      if (org.kind != _selectedKind) return false;
      if (q.isEmpty) return true;
      return '${org.name} ${org.subtitle}'.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries = _entries;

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
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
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
                      'Community directory',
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomTextField(
                hint: 'Search organizations...',
                prefixIcon: Icons.search,
                controller: _searchCtrl,
              ),
            ),
            const SizedBox(height: 14),

            // Segmented tabs: Shelters | Vets | Pet stores
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDim,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    for (final tab in _tabs)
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
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                children: [
                  if (entries.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: Text(
                          'No organizations match your search.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    )
                  else
                    for (final org in entries) ...[
                      _OrganizationCard(org: org),
                      const SizedBox(height: 12),
                    ],
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(14),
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
                                'Trusted community partners',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Professional profiles are reviewed by PetNet.',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrganizationCard extends StatelessWidget {
  final _OrgEntry org;

  const _OrganizationCard({required this.org});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      // TODO(day5): Shelter profile (page 11)
      onTap: () => comingSoon(context, 'Shelter profile'),
      child: Container(
        padding: const EdgeInsets.all(14),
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
              alignment: Alignment.center,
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
                          org.subtitle,
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const StatusBadge(BadgeKind.available, label: 'Verified'),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ActionIcon(
                  icon: Icons.phone_outlined,
                  onTap: () => comingSoon(context, 'Call ${org.name}'),
                ),
                const SizedBox(height: 8),
                _ActionIcon(
                  icon: Icons.chat_bubble_outline,
                  // TODO(day6): Chat screen (page 14)
                  onTap: () => comingSoon(context, 'Chat'),
                ),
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

  const _ActionIcon({required this.icon, required this.onTap});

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
          child: Icon(icon, size: 17, color: AppColors.brown),
        ),
      ),
    );
  }
}
