import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/app_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/removable_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/organizations/presentation/screens/community_directory_screen.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Page 8 - Filters
class FiltersScreen extends StatefulWidget {
  final SearchFilters initialFilters;

  const FiltersScreen({
    super.key,
    this.initialFilters = SearchFilters.empty,
  });

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  static const _speciesKeys = <(String, IconData?)>[
    ('All', Icons.pets_outlined),
    ('Dogs', Icons.pets),
    ('Cats', Icons.pets),
    ('Birds', Icons.flutter_dash),
    ('Rabbits', Icons.cruelty_free_outlined),
    ('Other', Icons.favorite_border),
  ];

  static const _ageGroups = [
    'Baby · under 6 months',
    'Young',
    'Adult',
    'Senior',
  ];

  static const _sexOptions = ['Any', 'Male', 'Female'];
  static const _sizeOptions = ['Any', 'Small', 'Medium', 'Large'];

  late SearchFilters _filters;
  late final TextEditingController _searchCtrl;

  String _speciesLabel(AppLocalizations l10n, String value) => switch (value) {
        'All' => l10n.filters_species_all,
        'Dogs' => l10n.filters_species_dogs,
        'Cats' => l10n.filters_species_cats,
        'Birds' => l10n.filters_species_birds,
        'Rabbits' => l10n.filters_species_rabbits,
        'Other' => l10n.filters_species_other,
        _ => value,
      };

  String _ageLabel(AppLocalizations l10n, String value) => switch (value) {
        'Baby · under 6 months' => l10n.filters_age_baby,
        'Young' => l10n.filters_age_young,
        'Adult' => l10n.filters_age_adult,
        'Senior' => l10n.filters_age_senior,
        _ => value,
      };

  String _sexLabel(AppLocalizations l10n, String value) => switch (value) {
        'Any' => l10n.filters_sex_any,
        'Male' => l10n.filters_sex_male,
        'Female' => l10n.filters_sex_female,
        _ => value,
      };

  String _sizeLabel(AppLocalizations l10n, String value) => switch (value) {
        'Any' => l10n.filters_size_any,
        'Small' => l10n.filters_size_small,
        'Medium' => l10n.filters_size_medium,
        'Large' => l10n.filters_size_large,
        _ => value,
      };

  String _activeChipLabel(AppLocalizations l10n, ActiveFilterChip chip) =>
      switch (chip.key) {
        'species' => _speciesLabel(l10n, chip.label),
        'size' => _sizeLabel(l10n, chip.label),
        'sex' => _sexLabel(l10n, chip.label),
        'ageGroup' => _ageLabel(l10n, chip.label),
        'ageRange' => l10n.filters_age_range_value(
            _filters.ageMin.round(),
            _filters.ageMax.round(),
          ),
        _ => chip.label,
      };

  @override
  void initState() {
    super.initState();
    _filters = widget.initialFilters;
    _searchCtrl = TextEditingController(text: _filters.query);
    _searchCtrl.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    if (_searchCtrl.text != _filters.query) {
      setState(() {
        _filters = _filters.copyWith(query: _searchCtrl.text);
      });
    }
  }

  @override
  void dispose() {
    _searchCtrl.removeListener(_onSearchChanged);
    _searchCtrl.dispose();
    super.dispose();
  }

  void _resetAll() {
    _searchCtrl.clear();
    setState(() {
      _filters = SearchFilters.empty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final chips = _filters.activeChips;

    return BlocBuilder<AnimalsCubit, AnimalsState>(
      builder: (context, state) {
        final resultCount = _filters.apply(state.listed).length;

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 0),
                  child: Row(
                    children: [
                      RoundIconButton(
                        icon: Icons.chevron_left,
                        onTap: () => Navigator.maybePop(context),
                      ),
                      Expanded(
                        child: Text(
                          l10n.filters_title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      TextButton(
                        onPressed: _resetAll,
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(44, 36),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(l10n.filters_reset_all),
                      ),
                    ],
                  ),
                ),

                // Body
                Expanded(
                  child: SingleChildScrollView(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          hint: l10n.filters_search_hint,
                          prefixIcon: Icons.search,
                          controller: _searchCtrl,
                        ),
                        const SizedBox(height: 14),

                        // Segmented Animals / Organizations switch
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceDim,
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.sm),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.06),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    l10n.filters_tab_animals,
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: AppColors.brown,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const CommunityDirectoryScreen(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    alignment: Alignment.center,
                                    child: Text(
                                      l10n.filters_tab_organizations,
                                      style:
                                          theme.textTheme.labelMedium?.copyWith(
                                        color: AppColors.textSecondary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        if (chips.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final c in chips)
                                RemovableChip(
                                  label: _activeChipLabel(l10n, c),
                                  onRemove: () => setState(() {
                                    _filters = _filters.removeChip(c.key);
                                  }),
                                ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 20),

                        // Species
                        _SectionTitle(
                          icon: Icons.pets,
                          title: l10n.filters_species_title,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final item in _speciesKeys)
                              AppChip(
                                label: _speciesLabel(l10n, item.$1),
                                icon: item.$2,
                                selected: _filters.species == item.$1,
                                onTap: () => setState(() {
                                  _filters =
                                      _filters.copyWith(species: item.$1);
                                }),
                              ),
                          ],
                        ),

                        const Divider(height: 32),

                        // Age (locale-independent)
                        _SectionTitle(
                          icon: Icons.schedule,
                          title: l10n.filters_age_title,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final group in _ageGroups)
                              AppChip(
                                label: _ageLabel(l10n, group),
                                selected: _filters.ageGroup == group,
                                onTap: () => setState(() {
                                  final already = _filters.ageGroup == group;
                                  _filters = _filters.copyWith(
                                    ageGroup: already ? null : group,
                                    clearAgeGroup: already,
                                  );
                                }),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.filters_age_range_label,
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              l10n.filters_age_range_value(
                                _filters.ageMin.round(),
                                _filters.ageMax.round(),
                              ),
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: AppColors.primary,
                            inactiveTrackColor: AppColors.surfaceDim,
                            thumbColor: AppColors.surface,
                            overlayColor:
                                AppColors.primary.withValues(alpha: 0.14),
                          ),
                          child: RangeSlider(
                            values:
                                RangeValues(_filters.ageMin, _filters.ageMax),
                            min: 0,
                            max: 15,
                            divisions: 15,
                            onChanged: (range) => setState(() {
                              _filters = _filters.copyWith(
                                ageMin: range.start,
                                ageMax: range.end,
                              );
                            }),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              NumberFormat.decimalPattern(
                                Localizations.localeOf(context).toLanguageTag(),
                              ).format(0),
                              style: theme.textTheme.labelSmall,
                            ),
                            Text(
                              l10n.filters_age_max_label,
                              style: theme.textTheme.labelSmall,
                            ),
                          ],
                        ),

                        const Divider(height: 32),

                        // Sex
                        _SectionTitle(
                          icon: Icons.person_outline,
                          title: l10n.filters_sex_title,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final sex in _sexOptions)
                              AppChip(
                                label: _sexLabel(l10n, sex),
                                selected: _filters.sex == sex,
                                onTap: () => setState(() {
                                  _filters = _filters.copyWith(sex: sex);
                                }),
                              ),
                          ],
                        ),

                        const Divider(height: 32),

                        // Size (visual only)
                        _SectionTitle(
                          icon: Icons.straighten,
                          title: l10n.filters_size_title,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final size in _sizeOptions)
                              AppChip(
                                label: _sizeLabel(l10n, size),
                                selected: _filters.size == size,
                                onTap: () => setState(() {
                                  _filters = _filters.copyWith(size: size);
                                }),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom action bar
                Container(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16),
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    border: Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: CustomButton(
                          label: l10n.filters_reset,
                          kind: ButtonKind.secondary,
                          onPressed: _resetAll,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 4,
                        child: CustomButton(
                          label: resultCount == 1
                              ? l10n.filters_show_one_result
                              : l10n.filters_show_results(resultCount),
                          onPressed: () {
                            context
                                .read<AnimalsCubit>()
                                .searchAnimals(filters: _filters);
                            Navigator.pop(context, _filters);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.brown),
        const SizedBox(width: 8),
        Text(title, style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}