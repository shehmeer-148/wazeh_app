import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

class CoreDashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onOpenDrawer;
  final String userInitial;

  const CoreDashboardAppBar({
    super.key,
    required this.title,
    required this.subtitle,
    this.onOpenDrawer,
    this.userInitial = 'S',
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.dashboardNavy,
      foregroundColor: AppColors.textWhite,
      elevation: 0,
      titleSpacing: 0,
      leading: onOpenDrawer == null
          ? null
          : IconButton(
              icon: const Icon(Icons.menu_rounded, color: AppColors.textWhite),
              onPressed: onOpenDrawer,
            ),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00C6FF), Color(0xFF7B2CBF)],
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'W',
              style: AppTextTheme.style(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: AppColors.textWhite,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextTheme.style(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textWhite,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextTheme.style(
                    fontSize: 11,
                    color: AppColors.textWhite70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.dashboardOrange,
            child: Text(
              userInitial,
              style: AppTextTheme.style(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textWhite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
