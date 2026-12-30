import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/services/connectivity_service.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// App-level banner shown cleanly above screens when the device is offline,
/// and hidden automatically when connectivity returns.
class OfflineBannerHost extends StatefulWidget {
  final Widget child;

  const OfflineBannerHost({super.key, required this.child});

  @override
  State<OfflineBannerHost> createState() => _OfflineBannerHostState();
}

class _OfflineBannerHostState extends State<OfflineBannerHost> {
  @override
  void initState() {
    super.initState();
    ConnectivityService.instance.start();
  }

  String _offlineLabel(BuildContext context) {
    final direct = AppLocalizations.of(context);
    if (direct != null) return direct.offline_banner;
    try {
      final lang = context.watch<SettingsCubit>().state.language;
      if (const ['en', 'fr', 'ar'].contains(lang)) {
        return lookupAppLocalizations(Locale(lang)).offline_banner;
      }
    } catch (_) {}
    return 'You are offline';
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ConnectivityService.instance.isOnline,
      builder: (context, isOnline, child) {
        final topInset = MediaQuery.paddingOf(context).top;
        final text = _offlineLabel(context);

        return Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              width: double.infinity,
              color: AppColors.brown,
              height: isOnline ? 0 : topInset + 32,
              child: isOnline
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        16,
                        topInset,
                        16,
                        4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            size: 14,
                            color: AppColors.white,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: !isOnline,
                child: child!,
              ),
            ),
          ],
        );
      },
      child: widget.child,
    );
  }
}
