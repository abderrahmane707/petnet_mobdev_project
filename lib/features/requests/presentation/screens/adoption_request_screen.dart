import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_image.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/requests/data/request_rules.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/home_screen.dart';

/// Page 12 - Send a request
class AdoptionRequestScreen extends StatefulWidget {
  final Animal animal;

  const AdoptionRequestScreen({super.key, required this.animal});

  @override
  State<AdoptionRequestScreen> createState() => _AdoptionRequestScreenState();
}

class _AdoptionRequestScreenState extends State<AdoptionRequestScreen> {
  bool _isFoster = false;
  int _housingIndex = 0;
  int _otherPetsIndex = 0;
  int _experienceIndex = 1;
  final _messageCtrl = TextEditingController();

  RequestBlockReason? get _blockReason => requestBlockReasonForAnimal(
        widget.animal,
        currentUserId: FirebaseAuth.instance.currentUser?.uid,
      );

  bool get _isOwnAnimal => _blockReason == RequestBlockReason.ownAnimal;

  @override
  void initState() {
    super.initState();
    if (_isOwnAnimal) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        MySnackBar.error(context, l10n.adopt_req_own_animal);
        Navigator.maybePop(context);
      });
    }
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickOption({
    required String title,
    required List<String> options,
    required int currentIndex,
    required ValueChanged<int> onSelected,
  }) async {
    final chosen = await showModalBottomSheet<int>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 8),
              for (var i = 0; i < options.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(options[i],
                      style: Theme.of(ctx).textTheme.bodyLarge),
                  trailing: i == currentIndex
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () => Navigator.pop(ctx, i),
                ),
            ],
          ),
        ),
      ),
    );
    if (chosen != null && mounted) {
      setState(() => onSelected(chosen));
    }
  }

  /// Called by MyProgressButton: spinner, no double tap, snackbar from result.
  Future<ReturnResult> _submit() async {
    final cubit = context.read<RequestsCubit>();
    final navigator = Navigator.of(context);
    final l10n = AppLocalizations.of(context)!;
    final animal = widget.animal;

    if (_isOwnAnimal) {
      MySnackBar.error(context, l10n.adopt_req_own_animal);
      Navigator.maybePop(context);
      return ReturnResult.fail(l10n.adopt_req_own_animal, code: 'own');
    }
    if (_blockReason == RequestBlockReason.missingOwner) {
      const msg = 'This animal has no owner account';
      MySnackBar.error(context, msg);
      return const ReturnResult.fail(msg, code: 'no_owner');
    }
    if (_blockReason == RequestBlockReason.adopted ||
        _blockReason == RequestBlockReason.deleted) {
      return const ReturnResult.fail('Animal not found.', code: 'not_found');
    }

    final housingOptions = [
      l10n.adopt_req_housing_apartment,
      l10n.adopt_req_housing_house,
      l10n.adopt_req_housing_shared,
      l10n.adopt_req_housing_other,
    ];
    final otherPetsOptions = [
      l10n.adopt_req_pets_none,
      l10n.adopt_req_pets_cats,
      l10n.adopt_req_pets_dogs,
      l10n.adopt_req_pets_other,
    ];
    final experienceOptions = [
      l10n.adopt_req_exp_first,
      l10n.adopt_req_exp_some,
      l10n.adopt_req_exp_experienced,
    ];

    final note = _messageCtrl.text.trim();
    final details =
        '${housingOptions[_housingIndex]} \u00b7 ${otherPetsOptions[_otherPetsIndex]} \u00b7 ${experienceOptions[_experienceIndex]}';

    final result = await cubit.addSent(
      animalId: animal.id,
      animalName: animal.name,
      shelterName: animal.shelterName,
      type: _isFoster ? 'Foster' : 'Adoption',
      message: note.isEmpty ? details : '$details\n$note',
    );

    if (result.state && mounted) {
      if (navigator.canPop()) {
        navigator.popUntil((route) => route.isFirst);
      } else {
        navigator.pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    }
    return (result.state && result.message.isEmpty)
        ? ReturnResult.ok(l10n.adopt_req_sent)
        : result;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final animal = widget.animal;

    final housingOptions = [
      l10n.adopt_req_housing_apartment,
      l10n.adopt_req_housing_house,
      l10n.adopt_req_housing_shared,
      l10n.adopt_req_housing_other,
    ];
    final otherPetsOptions = [
      l10n.adopt_req_pets_none,
      l10n.adopt_req_pets_cats,
      l10n.adopt_req_pets_dogs,
      l10n.adopt_req_pets_other,
    ];
    final experienceOptions = [
      l10n.adopt_req_exp_first,
      l10n.adopt_req_exp_some,
      l10n.adopt_req_exp_experienced,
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
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  Expanded(
                    child: Text(
                      l10n.adopt_req_title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Form body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Animal context card
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AnimalDetailsScreen(animal: animal),
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              child: AnimalImage(
                                animal: animal,
                                fit: BoxFit.cover,
                                width: 52,
                                height: 52,
                                iconSize: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    animal.name,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${animal.species} · ${animal.ageLabel} · ${animal.location}',
                                    style: theme.textTheme.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: AppColors.brown,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Adopt / Foster switch
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDim,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _TypeSegment(
                              label: l10n.adopt_req_adopt,
                              selected: !_isFoster,
                              onTap: () => setState(() => _isFoster = false),
                            ),
                          ),
                          Expanded(
                            child: _TypeSegment(
                              label: l10n.adopt_req_foster,
                              selected: _isFoster,
                              onTap: () => setState(() => _isFoster = true),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Dropdown rows
                    _SelectorField(
                      label: l10n.adopt_req_housing_label,
                      value: housingOptions[_housingIndex],
                      onTap: () => _pickOption(
                        title: l10n.adopt_req_housing_label,
                        options: housingOptions,
                        currentIndex: _housingIndex,
                        onSelected: (i) => _housingIndex = i,
                      ),
                    ),
                    const SizedBox(height: 14),

                    _SelectorField(
                      label: l10n.adopt_req_pets_label,
                      value: otherPetsOptions[_otherPetsIndex],
                      onTap: () => _pickOption(
                        title: l10n.adopt_req_pets_label,
                        options: otherPetsOptions,
                        currentIndex: _otherPetsIndex,
                        onSelected: (i) => _otherPetsIndex = i,
                      ),
                    ),
                    const SizedBox(height: 14),

                    _SelectorField(
                      label: l10n.adopt_req_exp_label,
                      value: experienceOptions[_experienceIndex],
                      onTap: () => _pickOption(
                        title: l10n.adopt_req_exp_label,
                        options: experienceOptions,
                        currentIndex: _experienceIndex,
                        onSelected: (i) => _experienceIndex = i,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Message box
                    Text(
                      l10n.adopt_req_message_label,
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _messageCtrl,
                      maxLines: 4,
                      style: theme.textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: l10n.adopt_req_message_hint(animal.name),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Thoughtful note helper box
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.trustBox,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                        border: Border.all(color: AppColors.greenBorder),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.check_circle_outline,
                              color: AppColors.green,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.adopt_req_note_title,
                                  style: theme.textTheme.titleSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.adopt_req_note_body,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    MyProgressButton(
                      label: l10n.adopt_req_submit,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeSegment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TypeSegment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 11),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: selected ? AppColors.white : AppColors.brown,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _SelectorField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _SelectorField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(value, style: theme.textTheme.bodyLarge),
                ),
                const Icon(Icons.chevron_right, color: AppColors.brown),
              ],
            ),
          ),
        ),
      ],
    );
  }
}