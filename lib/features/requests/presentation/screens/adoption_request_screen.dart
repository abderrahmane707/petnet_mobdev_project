import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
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
  static const _housingOptions = [
    'Apartment',
    'House with garden',
    'Shared home',
    'Other',
  ];
  static const _otherPetsOptions = [
    'No other pets',
    'Yes, cats',
    'Yes, dogs',
    'Yes, other pets',
  ];
  static const _experienceOptions = [
    'First-time pet parent',
    'Some experience',
    'Experienced owner',
  ];

  bool _isFoster = false;
  String _housing = _housingOptions.first;
  String _otherPets = _otherPetsOptions.first;
  String _experience = _experienceOptions[1];
  final _messageCtrl = TextEditingController();

  @override
  void dispose() {
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickOption({
    required String title,
    required List<String> options,
    required String current,
    required ValueChanged<String> onSelected,
  }) async {
    final chosen = await showModalBottomSheet<String>(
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
              for (final option in options)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(option, style: Theme.of(ctx).textTheme.bodyLarge),
                  trailing: option == current
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () => Navigator.pop(ctx, option),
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
    final animal = widget.animal;

    final note = _messageCtrl.text.trim();
    final details = '$_housing \u00b7 $_otherPets \u00b7 $_experience';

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
        ? const ReturnResult.ok('Request sent')
        : result;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final animal = widget.animal;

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
                      'Send a request',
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
                              child: SizedBox(
                                width: 52,
                                height: 52,
                                child: Image.asset(
                                  animal.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Container(
                                    color: AppColors.surfaceDim,
                                    child: const Icon(
                                      Icons.pets,
                                      color: AppColors.brown,
                                    ),
                                  ),
                                ),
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
                              label: 'Adopt',
                              selected: !_isFoster,
                              onTap: () => setState(() => _isFoster = false),
                            ),
                          ),
                          Expanded(
                            child: _TypeSegment(
                              label: 'Foster',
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
                      label: 'Your housing',
                      value: _housing,
                      onTap: () => _pickOption(
                        title: 'Your housing',
                        options: _housingOptions,
                        current: _housing,
                        onSelected: (v) => _housing = v,
                      ),
                    ),
                    const SizedBox(height: 14),

                    _SelectorField(
                      label: 'Do you have other pets?',
                      value: _otherPets,
                      onTap: () => _pickOption(
                        title: 'Do you have other pets?',
                        options: _otherPetsOptions,
                        current: _otherPets,
                        onSelected: (v) => _otherPets = v,
                      ),
                    ),
                    const SizedBox(height: 14),

                    _SelectorField(
                      label: 'Animal care experience',
                      value: _experience,
                      onTap: () => _pickOption(
                        title: 'Animal care experience',
                        options: _experienceOptions,
                        current: _experience,
                        onSelected: (v) => _experience = v,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Message box
                    Text(
                      'Message to the shelter',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _messageCtrl,
                      maxLines: 4,
                      style: theme.textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText:
                            'Tell them why ${animal.name} would be happy with you...',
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
                                  'A thoughtful note helps.',
                                  style: theme.textTheme.titleSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Share your routine, household and what kind of home you can offer.',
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
                      label: 'Send request',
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