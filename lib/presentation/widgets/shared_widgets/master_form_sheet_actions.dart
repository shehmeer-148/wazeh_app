import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';

class MasterFormSheetActions extends StatelessWidget {
  final String saveLabel;
  final VoidCallback onSave;

  const MasterFormSheetActions({
    required this.saveLabel,
    required this.onSave,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildButton(
            label: 'CANCEL',
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 12),
          _buildButton(label: saveLabel, onPressed: onSave),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: AppColors.textWhite,
        minimumSize: const Size(96, 48),
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        label,
        style: AppTextTheme.style(
          fontWeight: FontWeight.w700,
          color: AppColors.textWhite,
        ),
      ),
    );
  }
}
