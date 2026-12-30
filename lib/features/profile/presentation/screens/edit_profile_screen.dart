import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';
import 'package:petnet_mobdev_project/features/profile/data/profile_validators.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final organisationController = TextEditingController();
  final aboutController = TextEditingController();

  bool _filled = false;

  static const _bg = Color(0xFFF7EBDD);
  static const _brown = Color(0xFF4B2A1B);

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileCubit>().state.user;
    if (user.id.isNotEmpty) _fill(user);
  }

  /// Puts the stored profile into the fields, once.
  void _fill(UserModel user) {
    nameController.text = user.name;
    emailController.text = user.email;
    phoneController.text = user.phone;
    locationController.text = user.wilaya;
    organisationController.text = user.orgName;
    aboutController.text = user.about;
    _filled = true;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    organisationController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  Future<void> _changePhoto() async {
    final cubit = context.read<ProfileCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final path = await ImageStorageService.pickFromGallery();
    if (path == null || cubit.state.user.id.isEmpty) return;
    final result = await cubit.save(cubit.state.user.copyWith(avatar: path));
    MySnackBar.showOn(messenger, result.message, isError: !result.state);
    if (mounted) setState(() {});
  }

  /// Called by MyProgressButton (spinner, no double tap, snackbar from result).
  Future<ReturnResult> _save() async {
    final cubit = context.read<ProfileCubit>();
    final navigator = Navigator.of(context);
    final l10n = AppLocalizations.of(context)!;

    final base = cubit.state.user;
    if (base.id.isEmpty) {
      return ReturnResult.fail(l10n.edit_profile_no_user);
    }

    final updated = base.copyWith(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      wilaya: locationController.text.trim(),
      orgName: organisationController.text.trim(),
      about: aboutController.text.trim(),
    );

    // Validation layer 1 (screen). The repository validates again (layer 2).
    final error = validateProfileName(updated.name) ??
        validateProfileEmail(updated.email) ??
        validateProfilePhone(updated.phone) ??
        validateProfileWilaya(updated.wilaya);
    if (error != null) return ReturnResult.fail(error);

    final result = await cubit.save(updated);
    if (result.state && mounted) navigator.pop();
    return result;
  }

  Widget _sectionDivider(ThemeData theme, String title) {
    return Row(
      children: [
        Text(
          title,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(child: Divider(height: 1)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<ProfileCubit, ProfileState>(
      // The cubit may still be loading when the screen opens: fill once ready.
      listenWhen: (_, current) => !_filled && current.user.id.isNotEmpty,
      listener: (_, state) => _fill(state.user),
      child: Scaffold(
        backgroundColor: _bg,
        appBar: AppBar(
          backgroundColor: _bg,
          foregroundColor: _brown,
          elevation: 0,
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          leadingWidth: 64,
          leading: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: RoundIconButton(
              icon: Icons.chevron_left,
              onTap: () => Navigator.maybePop(context),
            ),
          ),
          title: Text(
            l10n.edit_profile_title,
            style: theme.textTheme.titleLarge?.copyWith(color: _brown),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: const Color(0xFFE9D4BD),
                        backgroundImage: ImageStorageService.provider(
                            context.watch<ProfileCubit>().state.user.avatar),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _changePhoto,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: l10n.edit_profile_name_label,
                hint: l10n.edit_profile_name_hint,
                controller: nameController,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                label: l10n.edit_profile_email_label,
                hint: l10n.edit_profile_email_hint,
                prefixIcon: Icons.mail_outline,
                controller: emailController,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                label: l10n.edit_profile_phone_label,
                hint: l10n.edit_profile_phone_hint,
                prefixIcon: Icons.phone_outlined,
                controller: phoneController,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                label: l10n.edit_profile_location_label,
                hint: l10n.edit_profile_location_hint,
                prefixIcon: Icons.location_on_outlined,
                controller: locationController,
              ),
              const SizedBox(height: 22),
              _sectionDivider(theme, l10n.edit_profile_org_section),
              const SizedBox(height: 14),
              CustomTextField(
                label: l10n.edit_profile_org_name_label,
                hint: l10n.edit_profile_org_name_hint,
                controller: organisationController,
              ),
              const SizedBox(height: 14),
              Text(l10n.edit_profile_desc_label,
                  style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              TextField(
                controller: aboutController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: l10n.edit_profile_desc_hint,
                  hintStyle: theme.textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textHint),
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.all(14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              MyProgressButton(
                label: l10n.edit_profile_save,
                onPressed: _save,
              ),
              const SizedBox(height: 12),
              CustomButton(
                label: l10n.edit_profile_cancel,
                kind: ButtonKind.secondary,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}