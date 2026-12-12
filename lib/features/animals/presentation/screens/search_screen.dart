import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/removable_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'animal_details_screen.dart';
import 'filters_screen.dart';

/// Page 7 - Search
class SearchScreen extends StatefulWidget {
  final SearchFilters initialFilters;

  const SearchScreen({
    super.key,
    this.initialFilters = SearchFilters.empty,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _searchCtrl;
  bool _suppressSearchListener = false;

  String _sortLabel(AppLocalizations l10n, AnimalSort sort) => switch (sort) {
        AnimalSort.nearest => l10n.search_sort_nearest,
        AnimalSort.farthest => l10n.search_sort_farthest,
        AnimalSort.name => l10n.search_sort_name,
      };

  String _chipLabel(AppLocalizations l10n, ActiveFilterChip chip) {
    switch (chip.key) {
      case 'species':
        return switch (chip.label) {
          'Dogs' => l10n.filters_species_dogs,
          'Cats' => l10n.filters_species_cats,
          'Birds' => l10n.filters_species_birds,
          'Rabbits' => l10n.filters_species_rabbits,
          'Other' => l10n.filters_species_other,
          _ => chip.label,
        };
      case 'size':
        return switch (chip.label) {
          'Small' => l10n.filters_size_small,
          'Medium' => l10n.filters_size_medium,
          'Large' => l10n.filters_size_large,
          _ => chip.label,
        };
      case 'sex':
        return switch (chip.label) {
          'Male' => l10n.filters_sex_male,
          'Female' => l10n.filters_sex_female,
          _ => chip.label,
        };
      case 'ageGroup':
        return switch (chip.label) {
          'Baby · under 6 months' => l10n.filters_age_baby,
          'Young' => l10n.filters_age_young,
          'Adult' => l10n.filters_age_adult,
          'Senior' => l10n.filters_age_senior,
          _ => chip.label,
        };
      default:
        return chip.label;
    }
  }

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController(text: widget.initialFilters.query);
    _searchCtrl.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<AnimalsCubit>();
      if (widget.initialFilters.activeCount > 0 ||
          widget.initialFilters.query.isNotEmpty) {
        cubit.searchAnimals(filters: widget.initialFilters);
      } else {
        cubit.resetSearch();
      }
    });
  }

  void _onSearchChanged() {
    if (_suppressSearchListener) return;
    final cubit = context.read<AnimalsCubit>();
    if (_searchCtrl.text != cubit.state.searchQuery) {
      cubit.searchAnimals(query: _searchCtrl.text);
    }
  }

  @override
  void dispose() {
    _searchCtrl.removeListener(_onSearchChanged);
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openFilters(SearchFilters currentFilters) async {
    final updated = await Navigator.push<SearchFilters>(
      context,
      MaterialPageRoute(
        builder: (_) => FiltersScreen(initialFilters: currentFilters),
      ),
    );
    if (updated != null && mounted) {
      if (_searchCtrl.text != updated.query) {
        _suppressSearchListener = true;
        _searchCtrl.text = updated.query;
        _suppressSearchListener = false;
      }
      context.read<AnimalsCubit>().searchAnimals(filters: updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: 1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: BlocBuilder<AnimalsCubit, AnimalsState>(
          builder: (context, state) {
            final filters = state.activeFilters;
            final results = state.searchResults;
            final chips = filters.activeChips;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                          l10n.search_title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(width: 44),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Search bar + filter button with badge
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hint: l10n.search_hint,
                          prefixIcon: Icons.search,
                          controller: _searchCtrl,
                          suffix: state.searchQuery.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.close, size: 18),
                                  onPressed: () {
                                    _suppressSearchListener = true;
                                    _searchCtrl.clear();
                                    _suppressSearchListener = false;
                                    context
                                        .read<AnimalsCubit>()
                                        .searchAnimals(query: '');
                                  },
                                ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          RoundIconButton(
                            icon: Icons.filter_alt_outlined,
                            onTap: () => _openFilters(filters),
                          ),
                          if (filters.activeCount > 0)
                            PositionedDirectional(
                              top: -5,
                              end: -5,
                              child: IgnorePointer(
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  alignment: Alignment.center,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    '${filters.activeCount}',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: AppColors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Active filter chips
                if (chips.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding:
                          const EdgeInsetsDirectional.symmetric(horizontal: 20),
                      itemCount: chips.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) => RemovableChip(
                        label: _chipLabel(l10n, chips[i]),
                        onRemove: () => context
                            .read<AnimalsCubit>()
                            .searchAnimals(
                              filters: filters.removeChip(chips[i].key),
                            ),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Result count + sort link
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.search_eyebrow,
                              style: theme.textTheme.labelSmall?.copyWith(
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              results.length == 1
                                  ? l10n.search_result_one
                                  : l10n.search_results_many(results.length),
                              style: theme.textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton<AnimalSort>(
                        initialValue: state.activeSort,
                        color: AppColors.surface,
                        onSelected: (value) => context
                            .read<AnimalsCubit>()
                            .searchAnimals(sort: value),
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: AnimalSort.nearest,
                            child: Text(l10n.search_sort_nearest),
                          ),
                          PopupMenuItem(
                            value: AnimalSort.farthest,
                            child: Text(l10n.search_sort_farthest),
                          ),
                          PopupMenuItem(
                            value: AnimalSort.name,
                            child: Text(l10n.search_sort_name),
                          ),
                        ],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _sortLabel(l10n, state.activeSort),
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 2),
                              const Icon(
                                Icons.chevron_right,
                                size: 18,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Results list
                Expanded(
                  child: state.status == AnimalsStatus.loading &&
                          state.animals.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        )
                      : state.status == AnimalsStatus.error &&
                              state.animals.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      state.message,
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    const SizedBox(height: 12),
                                    ElevatedButton(
                                      onPressed: () =>
                                          context.read<AnimalsCubit>().load(),
                                      child: Text(l10n.search_retry),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : state.isSearching && results.isEmpty
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.primary,
                                  ),
                                )
                              : results.isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsetsDirectional
                                            .symmetric(horizontal: 32),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.pets,
                                              size: 44,
                                              color: AppColors.textHint,
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              l10n.search_empty_title,
                                              style:
                                                  theme.textTheme.titleMedium,
                                              textAlign: TextAlign.center,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              l10n.search_empty_subtitle,
                                              style: theme.textTheme.bodySmall,
                                              textAlign: TextAlign.center,
                                            ),
                                            if (filters.activeCount > 0 ||
                                                state.searchQuery
                                                    .isNotEmpty) ...[
                                              const SizedBox(height: 10),
                                              TextButton(
                                                onPressed: () {
                                                  _suppressSearchListener =
                                                      true;
                                                  _searchCtrl.clear();
                                                  _suppressSearchListener =
                                                      false;
                                                  context
                                                      .read<AnimalsCubit>()
                                                      .resetSearch();
                                                },
                                                child: Text(
                                                  l10n.search_clear_filters,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      padding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              20, 0, 20, 20),
                                      itemCount: results.length,
                                      separatorBuilder: (_, _) =>
                                          const SizedBox(height: 12),
                                      itemBuilder: (_, i) => AnimalCard(
                                        animal: results[i],
                                        variant: AnimalCardVariant.row,
                                        onTap: () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => AnimalDetailsScreen(
                                                animal: results[i]),
                                          ),
                                        ),
                                      ),
                                    ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
