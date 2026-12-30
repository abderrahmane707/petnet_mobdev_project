import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/widgets/my_confirmation_dialog.dart';
import 'package:petnet_mobdev_project/core/config/posting_limits.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/listing_stats.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/my_animal_item.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_state.dart';

import 'listing_options.dart';
import 'my_animal_tile.dart';

/// Drop this inside the Owner profile (it does not scroll by itself, so put it
/// in the profile's existing ScrollView / ListView).
/// Needs a MyAnimalsCubit above it (BlocProvider in main.dart).
class MyAnimalsSection extends StatefulWidget {
  const MyAnimalsSection({super.key, this.onAnimalTap});

  final void Function(MyAnimalItem item)? onAnimalTap;

  @override
  State<MyAnimalsSection> createState() => _MyAnimalsSectionState();
}

class _MyAnimalsSectionState extends State<MyAnimalsSection> {
  @override
  void initState() {
    super.initState();
    // The cubit loads once at app start, before anybody signs in, so reload
    // every time the Owner profile opens.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<MyAnimalsCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final role = context.watch<ProfileCubit>().state.user.role;
    final hasPlus = context.watch<SettingsCubit>().state.hasPlus;
    final limit = activeListingLimit(role: role, hasPlus: hasPlus);
    final isShelter = role.trim().toLowerCase() == 'shelter';

    return BlocBuilder<MyAnimalsCubit, MyAnimalsState>(
      builder: (context, state) {
        final isFirstLoad =
            state.status == MyAnimalsStatus.loading && state.items.isEmpty;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    isShelter
                        ? AppLocalizations.of(context)!.profile_our_animals
                        : AppLocalizations.of(context)!.profile_my_animals_title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  limit == null
                      ? '${ListingStats(state.items).active}'
                      : '${ListingStats(state.items).active} / $limit',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (isFirstLoad)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (state.status == MyAnimalsStatus.error)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.message.isEmpty
                        ? AppLocalizations.of(context)!.tr_load_fail
                        : translateMessage(context, state.message),
                    style: const TextStyle(color: Colors.red),
                  ),
                  TextButton(
                    onPressed: () => context.read<MyAnimalsCubit>().load(),
                    child: Text(AppLocalizations.of(context)!.tr_retry),
                  ),
                ],
              )
            else if (state.items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(AppLocalizations.of(context)!.tr_none_posted),
              )
            else
              for (final item in state.items)
                MyAnimalTile(
                  item: item,
                  onEdit: () => showListingOptions(context, item.id),
                  onTap: widget.onAnimalTap == null
                      ? null
                      : () => widget.onAnimalTap!(item),
                  onDelete: () => MyConfirmationDialog.show(
                    context,
                    dialogType: 'delete',
                    title: AppLocalizations.of(context)!.tr_delete_q(item.name),
                    message: AppLocalizations.of(context)!.tr_no_undo,
                    confirmLabel: 'Delete',
                    onConfirm: () async {
                      final result = await context
                          .read<MyAnimalsCubit>()
                          .remove(item.id);

                      // Refresh the Home feed after a successful deletion.
                      if (result.state && context.mounted) {
                        await context.read<AnimalsCubit>().load();
                      }

                      return result;
                    },
                  ),
                ),
          ],
        );
      },
    );
  }
}