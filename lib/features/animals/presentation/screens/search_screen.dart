import 'package:flutter/material.dart';

import 'package:petnet_mobdev_project/features/animals/data/dummy_animals.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/removable_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'animal_details_screen.dart';
import 'filters_screen.dart';

enum _SortOrder { nearest, farthest, nameAz }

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
  late SearchFilters _filters;
  late final TextEditingController _searchCtrl;
  _SortOrder _sort = _SortOrder.nearest;

  String get _sortLabel => switch (_sort) {
        _SortOrder.nearest => 'Nearest',
        _SortOrder.farthest => 'Farthest',
        _SortOrder.nameAz => 'Name (A-Z)',
      };

  List<Animal> _sorted(List<Animal> list) {
    final copy = List<Animal>.of(list);
    switch (_sort) {
      case _SortOrder.nearest:
        copy.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      case _SortOrder.farthest:
        copy.sort((a, b) => b.distanceKm.compareTo(a.distanceKm));
      case _SortOrder.nameAz:
        copy.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    }
    return copy;
  }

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

  Future<void> _openFilters() async {
    final updated = await Navigator.push<SearchFilters>(
      context,
      MaterialPageRoute(
        builder: (_) => FiltersScreen(initialFilters: _filters),
      ),
    );
    if (updated != null && mounted) {
      setState(() {
        _filters = updated;
        if (_searchCtrl.text != updated.query) {
          _searchCtrl.text = updated.query;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _sorted(_filters.apply(kAnimals));
    final chips = _filters.activeChips;

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: 1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  Expanded(
                    child: Text(
                      'Search',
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      hint: 'Search by name or breed',
                      prefixIcon: Icons.search,
                      controller: _searchCtrl,
                      suffix: _searchCtrl.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () {
                                _searchCtrl.clear();
                                setState(() {
                                  _filters = _filters.copyWith(query: '');
                                });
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
                        onTap: _openFilters,
                      ),
                      if (_filters.activeCount > 0)
                        Positioned(
                          top: -5,
                          right: -5,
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
                                '${_filters.activeCount}',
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
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: chips.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => RemovableChip(
                    label: chips[i].label,
                    onRemove: () => setState(() {
                      _filters = _filters.removeChip(chips[i].key);
                    }),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 16),

            // Result count + sort link
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'A FRIEND IS WAITING',
                          style: theme.textTheme.labelSmall?.copyWith(
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${results.length} ${results.length == 1 ? 'animal' : 'animals'} found',
                          style: theme.textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<_SortOrder>(
                    initialValue: _sort,
                    color: AppColors.surface,
                    onSelected: (value) => setState(() => _sort = value),
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: _SortOrder.nearest,
                        child: Text('Nearest'),
                      ),
                      PopupMenuItem(
                        value: _SortOrder.farthest,
                        child: Text('Farthest'),
                      ),
                      PopupMenuItem(
                        value: _SortOrder.nameAz,
                        child: Text('Name (A-Z)'),
                      ),
                    ],
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _sortLabel,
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
              child: results.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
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
                              'No animals match your search',
                              style: theme.textTheme.titleMedium,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try adjusting your filters or search term.',
                              style: theme.textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                            if (_filters.activeCount > 0 ||
                                _filters.query.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              TextButton(
                                onPressed: () {
                                  _searchCtrl.clear();
                                  setState(
                                      () => _filters = SearchFilters.empty);
                                },
                                child: const Text('Clear all filters'),
                              ),
                            ],
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: results.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => AnimalCard(
                        animal: results[i],
                        variant: AnimalCardVariant.row,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AnimalDetailsScreen(animal: results[i]),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
