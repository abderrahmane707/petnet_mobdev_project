import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/app_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/adoption_request_screen.dart';
import 'animal_details_screen.dart';
import 'filters_screen.dart';
import 'search_screen.dart';


class AnimalsInNeedScreen extends StatefulWidget {
  const AnimalsInNeedScreen({super.key});

  @override
  State<AnimalsInNeedScreen> createState() => _AnimalsInNeedScreenState();
}

class _AnimalsInNeedScreenState extends State<AnimalsInNeedScreen> {
  static const _chips = ['All', 'Dogs', 'Cats', 'Injured'];
  String _chip = 'All';

  Future<void> _openFilters() async {
    final result = await Navigator.push<SearchFilters>(
      context,
      MaterialPageRoute(builder: (_) => const FiltersScreen()),
    );
    if (result != null && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SearchScreen(initialFilters: result),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: -1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: BlocBuilder<AnimalsCubit, AnimalsState>(
          builder: (context, state) {
            if (state.status == AnimalsStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }
            if (state.status == AnimalsStatus.error) {
              return Center(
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
                        onPressed: () => context.read<AnimalsCubit>().load(),
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final animals =
                state.urgent.where((a) => a.matchesChip(_chip)).toList();

            return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text('Animals in need of help',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text('${animals.length} animals are waiting for you',
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final c in _chips) ...[
                            AppChip(
                              label: c,
                              selected: _chip == c,
                              onTap: () => setState(() => _chip = c),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                  ),
                  RoundIconButton(
                    icon: Icons.tune,
                    onTap: _openFilters,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: animals.isEmpty
                  ? Center(
                      child: Text('No animals in this category.',
                          style: theme.textTheme.bodySmall),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                      itemCount: animals.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (_, i) => AnimalCard(
                        animal: animals[i],
                        variant: AnimalCardVariant.large,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AnimalDetailsScreen(animal: animals[i]),
                          ),
                        ),
                        onHelp: (animals[i].ownerId?.trim().isNotEmpty == true &&
                                animals[i].ownerId?.trim() ==
                                    FirebaseAuth.instance.currentUser?.uid)
                            ? null
                            : () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => AdoptionRequestScreen(
                                      animal: animals[i],
                                    ),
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