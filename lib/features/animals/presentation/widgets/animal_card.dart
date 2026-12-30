import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_age_text.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_distance_text.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_image.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// urgent  = horizontal carousel card on Home
/// compact = "Near you" grid card
/// large   = full-width card on "Animals in need of help"
/// row     = horizontal card with photo on left and details on right (Search)
enum AnimalCardVariant { urgent, compact, large, row }

class AnimalCard extends StatefulWidget {
  final Animal animal;
  final AnimalCardVariant variant;
  final VoidCallback? onTap;
  final VoidCallback? onHelp; // large variant only ("Help now")

  const AnimalCard({
    super.key,
    required this.animal,
    this.variant = AnimalCardVariant.compact,
    this.onTap,
    this.onHelp,
  });

  @override
  State<AnimalCard> createState() => _AnimalCardState();
}

class _AnimalCardState extends State<AnimalCard> {
  Animal get a => widget.animal;

  BadgeKind get _statusKind {
    if (a.isUrgent) return BadgeKind.urgent;
    switch (a.status) {
      case AnimalStatus.pending:
        return BadgeKind.pending;
      case AnimalStatus.adopted:
      case AnimalStatus.deleted:
        return BadgeKind.adopted;
      case AnimalStatus.available:
        return BadgeKind.available;
    }
  }

  String _localizedCondition(AppLocalizations l10n, String raw) {
    return switch (raw.trim().toLowerCase()) {
      'injured' => l10n.condition_injured,
      'abandoned' => l10n.condition_abandoned,
      _ => raw,
    };
  }

  String _localizedSex(AppLocalizations l10n, String raw) {
    return switch (raw.trim().toLowerCase()) {
      'male' => l10n.filters_sex_male,
      'female' => l10n.filters_sex_female,
      'unknown' => l10n.post_sex_unknown,
      _ => raw,
    };
  }

  Widget _heart() {
    final fav = context.watch<SavedCubit>().state.isSaved(a.id);
    return GestureDetector(
      onTap: () async {
        final result = await context.read<SavedCubit>().toggle(a.id);
        if (!mounted) return;
        if (result.state) {
          MySnackBar.success(context, result.message);
        } else {
          MySnackBar.error(context, result.message);
        }
      },
      child: Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(
          fav ? Icons.favorite : Icons.favorite_border,
          size: 18,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _photo(double height) {
    final v = widget.variant;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimalImage(animal: a, fit: BoxFit.cover, iconSize: 40),
            if (a.isUrgent && v != AnimalCardVariant.compact)
              const PositionedDirectional(
                top: 10,
                start: 10,
                child: StatusBadge(BadgeKind.urgent),
              ),
            if (v != AnimalCardVariant.urgent)
              PositionedDirectional(top: 8, end: 8, child: _heart()),
          ],
        ),
      ),
    );
  }

  Widget _urgentBody(BuildContext context, TextTheme t) {
    final l10n = AppLocalizations.of(context)!;
    final age = animalAgeText(context, a.ageLabel);
    final condition =
        a.condition != null ? _localizedCondition(l10n, a.condition!) : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _photo(150),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 10, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(a.name, style: t.titleLarge),
              const SizedBox(height: 2),
              Text.rich(
                TextSpan(
                  style: t.bodySmall,
                  children: [
                    TextSpan(text: age),
                    if (condition != null && condition.isNotEmpty) ...[
                      const TextSpan(text: ' · '),
                      TextSpan(
                        text: condition,
                        style: t.bodySmall?.copyWith(
                          color: AppColors.urgent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(a.shelterName, style: t.bodySmall),
            ],
          ),
        ),
      ],
    );
  }

  Widget _compactBody(BuildContext context, TextTheme t) {
    final distance = animalDistanceText(context, a);
    final age = animalAgeText(context, a.ageLabel);
    final meta = [
      age.trim(),
      if (distance.isNotEmpty) distance,
    ].where((s) => s.isNotEmpty).join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _photo(130),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(6, 8, 6, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(a.name, style: t.titleLarge?.copyWith(fontSize: 18)),
              if (meta.isNotEmpty) Text(meta, style: t.bodySmall),
              const SizedBox(height: 6),
              StatusBadge(_statusKind),
            ],
          ),
        ),
      ],
    );
  }

  Widget _largeBody(BuildContext context, TextTheme t) {
    final l10n = AppLocalizations.of(context)!;
    final age = animalAgeText(context, a.ageLabel);
    final condition =
        a.condition != null ? _localizedCondition(l10n, a.condition!) : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _photo(200),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 12, 10, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(a.name, style: t.headlineSmall)),
                  if (condition != null && condition.isNotEmpty)
                    StatusBadge(BadgeKind.condition, label: condition),
                ],
              ),
              const SizedBox(height: 2),
              Text(age, style: t.bodySmall),
              const SizedBox(height: 8),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      a.shelterName,
                      style: t.labelMedium?.copyWith(fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusBadge(
                    BadgeKind.available,
                    label: l10n.directory_verified,
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      l10n.card_waiting_days(a.waitingDays),
                      style: t.bodySmall,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: widget.onHelp,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 22,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                    child: Text(
                      l10n.card_help_now,
                      style: t.labelMedium
                          ?.copyWith(color: AppColors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _rowBody(BuildContext context, TextTheme t) {
    final l10n = AppLocalizations.of(context)!;
    final distance = animalDistanceText(context, a);
    final age = animalAgeText(context, a.ageLabel);
    final sex = _localizedSex(l10n, a.sex);
    final subtitle = [
      if (age.isNotEmpty) age,
      if (sex.isNotEmpty) sex,
    ].join(' · ');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AnimalImage(
            animal: a,
            fit: BoxFit.cover,
            width: 96,
            height: 96,
            iconSize: 36,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              vertical: 2,
              horizontal: 2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        a.name,
                        style: t.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    _heart(),
                  ],
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: t.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (distance.isNotEmpty) ...[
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
                          distance,
                          style: t.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 6),
                StatusBadge(_statusKind),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final body = switch (widget.variant) {
      AnimalCardVariant.urgent => _urgentBody(context, t),
      AnimalCardVariant.compact => _compactBody(context, t),
      AnimalCardVariant.large => _largeBody(context, t),
      AnimalCardVariant.row => _rowBody(context, t),
    };

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: Container(
        width: widget.variant == AnimalCardVariant.urgent ? 230 : null,
        padding: const EdgeInsetsDirectional.all(6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
        ),
        child: body,
      ),
    );
  }
}