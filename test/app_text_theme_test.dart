import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wazeh_app/core/theme/app_colors.dart';
import 'package:wazeh_app/core/theme/app_text_theme.dart';

void main() {
  test('app theme provides shared colors and text styles', () {
    final theme = AppTextTheme.light;

    expect(theme.scaffoldBackgroundColor, AppColors.appBackground);
    expect(theme.textTheme.bodyMedium?.color, AppColors.textDark);
    expect(theme.textTheme.bodyMedium?.fontSize, 14);
    expect(
      AppTextTheme.style(fontSize: 18, fontWeight: FontWeight.w700).fontSize,
      18,
    );
    expect(AmsiotColors.dashboardNavy, AppColors.dashboardNavy);
  });
}
