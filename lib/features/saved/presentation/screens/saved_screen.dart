import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_state.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  static const _bg = Color(0xFFF7EBDD);
  static const _brown = Color(0xFF4B2A1B);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final savedState = context.watch<SavedCubit>().state;
    final animalsState = context.watch<AnimalsCubit>().state;

    Widget body;
    if (savedState.status == SavedStatus.loading ||
        (animalsState.status == AnimalsStatus.loading &&
            animalsState.animals.isEmpty)) {
      body = const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    } else if (savedState.status == SavedStatus.error) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                savedState.message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.read<SavedCubit>().load(),
                child: Text(l10n.saved_retry),
              ),
            ],
          ),
        ),
      );
    } else if (animalsState.status == AnimalsStatus.error &&
        animalsState.animals.isEmpty) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                animalsState.message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.read<AnimalsCubit>().load(),
                child: Text(l10n.saved_retry),
              ),
            ],
          ),
        ),
      );
    } else {
      final saved = animalsState.animals
          .where((a) => savedState.isSaved(a.id))
          .toList();

      if (saved.isEmpty) {
        body = Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.favorite_border,
                  size: 48,
                  color: AppColors.brown,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.saved_empty_title,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.saved_empty_subtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      } else {
        body = ListView.separated(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 24),
          itemCount: saved.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, i) => AnimalCard(
            animal: saved[i],
            variant: AnimalCardVariant.row,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AnimalDetailsScreen(animal: saved[i]),
              ),
            ),
          ),
        );
      }
    }

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        foregroundColor: _brown,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          l10n.saved_title,
          style: theme.textTheme.titleLarge?.copyWith(color: _brown),
        ),
      ),
      body: body,
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 2,
        onTap: (i) => navigateToTab(context, i, currentIndex: 2),
      ),
    );
  }
}