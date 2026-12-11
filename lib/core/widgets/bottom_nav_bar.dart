import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Tabs: 0 Home, 1 Search, 2 Saved, 3 Requests, 4 Profile.
/// When the signed-in role is owner or shelter the middle slot becomes the
/// round Post button. Use currentIndex = -1 for no highlight.
class PetNetBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool showPost;
  final VoidCallback? onPost;

  const PetNetBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.showPost = false,
    this.onPost,
  });

  static const _icons = <(IconData, IconData)>[
    (Icons.home_outlined, Icons.home_rounded),
    (Icons.search, Icons.search),
    (Icons.favorite_border, Icons.favorite),
    (Icons.assignment_outlined, Icons.assignment),
    (Icons.person_outline, Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    AuthCubit? authCubit;
    try {
      authCubit = BlocProvider.of<AuthCubit>(context, listen: true);
    } catch (_) {}
    final effectiveShowPost = authCubit != null
        ? showPostForRole(authCubit.state.role)
        : showPost;
    final effectiveOnPost = onPost ?? () => navigateToPost(context);
    final l10n = AppLocalizations.of(context);
    final labels = <String>[
      l10n?.nav_home ?? 'Home',
      l10n?.nav_search ?? 'Search',
      l10n?.nav_saved ?? 'Saved',
      l10n?.nav_requests ?? 'Requests',
      l10n?.nav_profile ?? 'Profile',
    ];
    final postLabel = l10n?.nav_post ?? 'Post';

    const barHeight = 68.0;
    const bottomGap = 12.0;
    final extra = effectiveShowPost ? 26.0 : 0.0;
    final labelStyle = Theme.of(context)
        .textTheme
        .labelSmall
        ?.copyWith(fontSize: 10.5, fontWeight: FontWeight.w800);

    return SafeArea(
      top: false,
      child: SizedBox(
        height: barHeight + bottomGap + extra,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 16,
              right: 16,
              bottom: bottomGap,
              height: barHeight,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.brown,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  children: [
                    for (var i = 0; i < _icons.length; i++)
                      Expanded(
                        child: (effectiveShowPost && i == 2)
                            ? GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: effectiveOnPost,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 22),
                                    const SizedBox(height: 3),
                                    Text(
                                      postLabel,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: labelStyle?.copyWith(
                                          color: AppColors.textOnDark),
                                    ),
                                  ],
                                ),
                              )
                            : _NavItem(
                                icon: i == currentIndex
                                    ? _icons[i].$2
                                    : _icons[i].$1,
                                label: labels[i],
                                selected: i == currentIndex,
                                style: labelStyle,
                                onTap: () => onTap(i),
                              ),
                      ),
                  ],
                ),
              ),
            ),
            if (effectiveShowPost)
              Align(
                alignment: Alignment.topCenter,
                child: GestureDetector(
                  onTap: effectiveOnPost,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: AppColors.background, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.brown.withValues(alpha: 0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add, color: AppColors.white, size: 30),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final TextStyle? style;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.style,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.surfaceDim;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 3),
          Text(label, style: style?.copyWith(color: color)),
        ],
      ),
    );
  }
}