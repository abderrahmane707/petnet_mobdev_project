
import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/features/requests/data/models/request_item.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';

/// Received adoption/foster request with Decline / Accept buttons.
/// Used by the Dashboard (23/24) and Incoming requests (25).
class RequestCard extends StatelessWidget {
  final RequestItem request;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const RequestCard({
    super.key,
    required this.request,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFFE9D4BD),
                backgroundImage: AssetImage('assets/images/profile.png'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(request.requesterName,
                        style: theme.textTheme.titleSmall),
                    Text('${AppLocalizations.of(context)!.tr_for_animal(request.animalName)} \u00b7 ${translateMessage(context, request.type)}',
                        style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(AppLocalizations.of(context)!.tr_new,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEBDCC8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(request.message, style: theme.textTheme.bodySmall),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  label: AppLocalizations.of(context)!.tr_decline,
                  kind: ButtonKind.secondary,
                  onPressed: onDecline,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CustomButton(label: AppLocalizations.of(context)!.tr_accept, onPressed: onAccept),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
