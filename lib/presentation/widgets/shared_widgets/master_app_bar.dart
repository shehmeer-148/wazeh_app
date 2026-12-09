import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';

/// Reusable AppBar for all Master Screens
class MasterAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String userInitial;
  final VoidCallback? onBackPressed;

  const MasterAppBar({
    super.key,
    required this.title,
    this.userInitial = 'S',
    this.onBackPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.dashboardNavy,
      foregroundColor: AppColors.textWhite,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textWhite),
        onPressed: onBackPressed ?? () => Navigator.maybePop(context),
      ),
      title: Text(
        title,
        style: AppTextTheme.style(
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: AppColors.textWhite,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: CircleAvatar(
            radius: 15,
            backgroundColor: AppColors.accentOrange,
            child: Text(
              userInitial,
              style: AppTextTheme.style(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
