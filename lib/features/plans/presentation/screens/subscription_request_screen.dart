import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/config/plan_config.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/services/sync/subscription_sync.dart';
import 'package:petnet_mobdev_project/features/plans/data/subscription_info.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Page 28 - Subscription request
class SubscriptionRequestScreen extends StatefulWidget {
  const SubscriptionRequestScreen({super.key});

  @override
  State<SubscriptionRequestScreen> createState() =>
      _SubscriptionRequestScreenState();
}

class _SubscriptionRequestScreenState extends State<SubscriptionRequestScreen> {
  static const _brown = Color(0xFF4B2A1B);
  static const _orange = Color(0xFFE07B39);
  static const _methodKeys = ['baridimob', 'ccp', 'cash'];
  /// Differs per account and year, so the admin can match the transfer.
  String get _paymentRef {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final short = uid.length > 6 ? uid.substring(0, 6) : uid;
    return 'PN-${DateTime.now().year}-${short.toUpperCase()}';
  }

  int _method = 0;
  bool _submitting = false;
  Uint8List? _receiptBytes;
  String? _receiptName;

  Future<void> _pickReceipt() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final path = await ImageStorageService.pickFromGallery();
      if (path == null) return;
      final bytes = await File(path).readAsBytes();
      if (bytes.length > PlanConfig.maxReceiptBytes) {
        await ImageStorageService.delete(path);
        if (mounted) {
          MySnackBar.showOn(
            messenger,
            'Receipt must be 200 KB or smaller. Please choose a smaller image.',
            isError: true,
          );
        }
        return;
      }
      await ImageStorageService.delete(path);
      if (mounted) {
        setState(() {
          _receiptBytes = bytes;
          _receiptName = path.split(Platform.pathSeparator).last;
        });
      }
    } catch (_) {
      MySnackBar.showOn(
        messenger,
        'Could not pick the receipt image.',
        isError: true,
      );
    }
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      MySnackBar.showOn(messenger, 'Please sign in first.', isError: true);
      return;
    }

    if (SubscriptionSync.instance.info.hasPendingRequest) {
      MySnackBar.showOn(messenger, l10n.manage_status_pending);
      return;
    }

    setState(() => _submitting = true);
    try {
      await FirebaseFirestore.instance
          .collection(CloudPaths.subscriptions)
          .add({
        CloudPaths.uid: user.uid,
        CloudPaths.plan: 'community_plus',
        CloudPaths.method: _methodKeys[_method],
        CloudPaths.reference: _paymentRef,
        if (_receiptBytes != null) CloudPaths.receipt: Blob(_receiptBytes!),
        CloudPaths.status: 'pending',
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      setState(() {
        _receiptBytes = null;
        _receiptName = null;
      });
      MySnackBar.showOn(messenger, l10n.sub_sent_snackbar);
    } catch (_) {
      if (mounted) {
        MySnackBar.showOn(
          messenger,
          'Could not submit subscription request. Check your connection.',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Widget _methodCard(
      ThemeData theme, List<(String, String, String)> methods, int i) {
    final m = methods[i];
    final selected = _method == i;
    return GestureDetector(
      onTap: () => setState(() => _method = i),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE9D4BD),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(m.$1,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(color: AppColors.brown)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.$2, style: theme.textTheme.titleSmall),
                  Text(m.$3, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBanner(ThemeData theme, String status) {
    final (IconData icon, Color color, Color bg, String label) =
        switch (status) {
      'active' => (
          Icons.check_circle_outline,
          AppColors.green,
          AppColors.greenSoft,
          AppLocalizations.of(context)!.tr_sub_active,
        ),
      'expired' => (
          Icons.event_busy,
          AppColors.pending,
          AppColors.pendingSoft,
          AppLocalizations.of(context)!.manage_status_expired,
        ),
      'rejected' => (
          Icons.error_outline,
          Colors.red,
          Colors.red.withValues(alpha: 0.08),
          AppLocalizations.of(context)!.tr_sub_rejected,
        ),
      _ => (
          Icons.schedule,
          AppColors.pending,
          AppColors.pendingSoft,
          AppLocalizations.of(context)!.tr_sub_pending,
        ),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final methods = [
      ('Ba', l10n.sub_method_baridimob, l10n.sub_method_transfer_desc),
      ('CC', l10n.sub_method_ccp, l10n.sub_method_transfer_desc),
      ('Ca', l10n.sub_method_cash, l10n.sub_method_cash_desc),
    ];

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: true,
        onTap: (i) => navigateToTab(context, i, role: 'shelter'),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          children: [
            Row(
              children: [
                RoundIconButton(
                  icon: Icons.chevron_left,
                  onTap: () => Navigator.maybePop(context),
                ),
                Expanded(
                  child: Text(l10n.sub_title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 44),
              ],
            ),
            const SizedBox(height: 16),

            StreamBuilder<void>(
              stream: SubscriptionSync.instance.changes,
              builder: (context, _) {
                final status = SubscriptionSync.instance.info.status;
                if (status == PlanStatus.none) return const SizedBox.shrink();
                return _statusBanner(theme, status.name);
              },
            ),

            // Chosen plan
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _brown,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.sub_plan_name,
                            style: theme.textTheme.titleLarge
                                ?.copyWith(color: Colors.white)),
                        Text(
                          '${PlanConfig.formattedPriceDa} ${AppLocalizations.of(context)!.plans_per_month}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: _orange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.maybePop(context),
                    child: Text(l10n.sub_change,
                        style: const TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        )),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            Text(l10n.sub_choose_method, style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            for (var i = 0; i < methods.length; i++)
              _methodCard(theme, methods, i),
            const SizedBox(height: 4),

            // Payment reference
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.sub_payment_ref_label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                        letterSpacing: 1,
                      )),
                  const SizedBox(height: 4),
                  Text(_paymentRef, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    l10n.sub_payment_ref_help,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Upload receipt (optional, <= 200 KB)
            GestureDetector(
              onTap: _pickReceipt,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _receiptBytes != null
                        ? AppColors.green
                        : AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      _receiptBytes != null
                          ? Icons.check_circle_outline
                          : Icons.file_upload_outlined,
                      color: _receiptBytes != null
                          ? AppColors.green
                          : AppColors.primary,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _receiptBytes != null
                          ? (_receiptName ?? AppLocalizations.of(context)!.tr_receipt_ok)
                          : l10n.sub_upload_title,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: _receiptBytes != null
                            ? AppColors.green
                            : AppColors.primary,
                      ),
                    ),
                    Text(
                      _receiptBytes != null
                          ? AppLocalizations.of(context)!.tr_tap_change((_receiptBytes!.length / 1024).toStringAsFixed(0))
                          : l10n.sub_upload_formats,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Waiting box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.pendingSoft,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.pendingBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.schedule,
                      size: 18, color: AppColors.pending),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.sub_waiting_title,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.pending,
                              fontWeight: FontWeight.w700,
                            )),
                        Text(
                          l10n.sub_waiting_body,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: AppColors.pending),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            CustomButton(
              label: _submitting ? AppLocalizations.of(context)!.tr_sending : l10n.sub_submit_button,
              onPressed: _submitting ? () {} : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
