import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';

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
            a.image.isEmpty
                ? Container(
                    color: AppColors.surfaceDim,
                    child:
                        const Icon(Icons.pets, size: 40, color: AppColors.brown),
                  )
                : Image(
                    image: ImageStorageService.provider(a.image),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: AppColors.surfaceDim,
                      child: const Icon(
                        Icons.pets,
                        size: 40,
                        color: AppColors.brown,
                      ),
                    ),
                  ),
            if (a.isUrgent && v != AnimalCardVariant.compact)
              const Positioned(
                top: 10,
                left: 10,
                child: StatusBadge(BadgeKind.urgent),
              ),
            if (v != AnimalCardVariant.urgent)
              Positioned(top: 8, right: 8, child: _heart()),
          ],
        ),
      ),
    );
  }

  Widget _urgentBody(TextTheme t) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _photo(150),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.name, style: t.titleLarge),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    style: t.bodySmall,
                    children: [
                      TextSpan(text: a.ageLabel),
                      if (a.condition != null) ...[
                        const TextSpan(text: ' · '),
                        TextSpan(
                          text: a.condition,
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

  Widget _compactBody(TextTheme t) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _photo(130),
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 8, 6, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.name, style: t.titleLarge?.copyWith(fontSize: 18)),
                Text('${a.ageLabel} · ${a.distanceLabel}', style: t.bodySmall),
                const SizedBox(height: 6),
                StatusBadge(_statusKind),
              ],
            ),
          ),
        ],
      );

  Widget _largeBody(TextTheme t) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _photo(200),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(a.name, style: t.headlineSmall)),
                    if (a.condition != null)
                      StatusBadge(BadgeKind.condition, label: a.condition),
                  ],
                ),
                const SizedBox(height: 2),
                Text(a.ageLabel, style: t.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(a.shelterName,
                        style: t.labelMedium?.copyWith(fontSize: 12)),
                    const SizedBox(width: 8),
                    const StatusBadge(BadgeKind.available, label: 'Verified'),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Waiting ${a.waitingDays} days', style: t.bodySmall),
                    ElevatedButton(
                      onPressed: widget.onHelp,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                      child: Text(
                        'Help now',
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

  Widget _rowBody(TextTheme t) => Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: SizedBox(
              width: 96,
              height: 96,
              child: a.image.isEmpty
                  ? Container(
                      color: AppColors.surfaceDim,
                      child: const Icon(
                        Icons.pets,
                        size: 36,
                        color: AppColors.brown,
                      ),
                    )
                  : Image(
                      image: ImageStorageService.provider(a.image),
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: AppColors.surfaceDim,
                        child: const Icon(
                          Icons.pets,
                          size: 36,
                          color: AppColors.brown,
                        ),
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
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
                  Text(
                    '${a.ageLabel} · ${a.sex}',
                    style: t.bodySmall,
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
                          a.distanceLabel,
                          style: t.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  StatusBadge(_statusKind),
                ],
              ),
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final body = switch (widget.variant) {
      AnimalCardVariant.urgent => _urgentBody(t),
      AnimalCardVariant.compact => _compactBody(t),
      AnimalCardVariant.large => _largeBody(t),
      AnimalCardVariant.row => _rowBody(t),
    };

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: Container(
        width: widget.variant == AnimalCardVariant.urgent ? 230 : null,
        padding: const EdgeInsets.all(6),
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