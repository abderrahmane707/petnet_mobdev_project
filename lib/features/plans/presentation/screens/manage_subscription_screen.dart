import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/config/plan_config.dart';
import 'package:petnet_mobdev_project/core/services/sync/subscription_sync.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/plans/data/subscription_info.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'subscription_request_screen.dart';

/// Status, renewal date and renewal request for Community Plus.
class ManageSubscriptionScreen extends StatefulWidget {
  const ManageSubscriptionScreen({super.key});

  @override
  State<ManageSubscriptionScreen> createState() =>
      _ManageSubscriptionScreenState();
}

class _ManageSubscriptionScreenState extends State<ManageSubscriptionScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<void>(
          stream: SubscriptionSync.instance.changes,
          builder: (context, _) {
            final info = SubscriptionSync.instance.info;
            final until = info.planUntil;
            final status = switch (info.status) {
              PlanStatus.active => l10n.manage_status_active,
              PlanStatus.pending => l10n.manage_status_pending,
              PlanStatus.expired => l10n.manage_status_expired,
              PlanStatus.rejected => l10n.manage_status_rejected,
              PlanStatus.none => l10n.manage_status_none,
            };
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              children: [
                Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.chevron_left,
                      onTap: () => Navigator.maybePop(context),
                    ),
                    Expanded(
                      child: Text(l10n.manage_title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.sub_plan_name,
                          style: theme.textTheme.titleLarge),
                      Text(
                          '${PlanConfig.formattedPriceDa} · '
                          '${l10n.plans_per_month}',
                          style: theme.textTheme.bodySmall),
                      const SizedBox(height: 12),
                      Text(status,
                          style: theme.textTheme.titleMedium?.copyWith(
                              color: info.hasPlus
                                  ? AppColors.green
                                  : AppColors.pending)),
                      if (until != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          info.hasPlus
                              ? l10n.manage_renews_on(_date(until))
                              : l10n.manage_ended_on(_date(until)),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                      if (info.hasPlus && info.hasPendingRequest) ...[
                        const SizedBox(height: 8),
                        Text(l10n.manage_status_pending,
                            style: theme.textTheme.bodySmall),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                if (!info.hasPendingRequest)
                  CustomButton(
                    label: l10n.manage_renew,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SubscriptionRequestScreen(),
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

  String _date(DateTime date) =>
      MaterialLocalizations.of(context).formatMediumDate(date);
}
