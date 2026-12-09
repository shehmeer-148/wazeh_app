import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

class EnergyBarChartPainter extends CustomPainter {
  final List<(String, double)> data;
  EnergyBarChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 34.0;
    const bottomPad = 22.0;
    final chartWidth = size.width - leftPad;
    final chartHeight = size.height - bottomPad;
    const maxVal = 1000.0;

    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (int i = 0; i <= 4; i++) {
      final y = chartHeight - (chartHeight * (i / 4));
      canvas.drawLine(Offset(leftPad, y), Offset(size.width, y), gridPaint);

      textPainter.text = TextSpan(
        text: '${i * 250}',
        style: AppTextTheme.style(
          fontSize: 9,
          color: AppColors.textSubtle,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(0, y - 6));
    }

    final barSlotWidth = chartWidth / data.length;
    final barWidth = barSlotWidth * 0.52;
    final barPaint = Paint()..color = AppColors.dashboardNavyLight;

    for (int i = 0; i < data.length; i++) {
      final (label, val) = data[i];
      final barHeight = (val / maxVal) * chartHeight;
      final left = leftPad + (i * barSlotWidth) + (barSlotWidth - barWidth) / 2;
      final top = chartHeight - barHeight;

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(left, top, barWidth, barHeight),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        barPaint,
      );

      textPainter.text = TextSpan(
        text: label,
        style: AppTextTheme.style(
          fontSize: 8.5,
          color: AppColors.textSlate,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(left + (barWidth - textPainter.width) / 2, chartHeight + 5),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AvailabilityAreaChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 36.0;
    const bottomPad = 22.0;
    final chartWidth = size.width - leftPad;
    final chartHeight = size.height - bottomPad;

    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    final yLabels = ['0', '200k', '400k', '600k', '800k'];
    for (int i = 0; i < yLabels.length; i++) {
      final y = chartHeight - (chartHeight * (i / 4));
      canvas.drawLine(Offset(leftPad, y), Offset(size.width, y), gridPaint);
      textPainter.text = TextSpan(
        text: yLabels[i],
        style: AppTextTheme.style(
          fontSize: 10,
          color: AppColors.textSlate,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(0, y - 6));
    }

    final p1 = Offset(
      leftPad + chartWidth * 0.25,
      chartHeight * (1 - 675 / 800),
    );
    final p2 = Offset(
      leftPad + chartWidth * 0.78,
      chartHeight * (1 - 125 / 800),
    );

    final areaPath = Path()
      ..moveTo(p1.dx, chartHeight)
      ..lineTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..lineTo(p2.dx, chartHeight)
      ..close();

    canvas.drawPath(
      areaPath,
      Paint()..color = AppColors.chartGreen.withValues(alpha: 0.16),
    );

    canvas.drawLine(
      p1,
      p2,
      Paint()
        ..color = AppColors.chartGreen
        ..strokeWidth = 2,
    );

    for (final (label, x) in [('Oct', p1.dx), ('Nov', p2.dx)]) {
      textPainter.text = TextSpan(
        text: label,
        style: AppTextTheme.style(
          fontSize: 10,
          color: AppColors.textSlate,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, chartHeight + 5),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ProductiveTimeChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 36.0;
    const bottomPad = 26.0;
    final chartWidth = size.width - leftPad;
    final chartHeight = size.height - bottomPad;
    const maxVal = 1500.0;

    // Highlight Variance vs Target zone (last 3 columns)
    final varianceStartX = leftPad + chartWidth * (6 / 9);
    canvas.drawRect(
      Rect.fromLTWH(varianceStartX, 0, chartWidth * (3 / 9), chartHeight),
      Paint()..color = AppColors.chartGreen.withValues(alpha: 0.08),
    );

    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (int i = 0; i <= 6; i++) {
      final val = i * 250;
      final y = chartHeight - (chartHeight * (val / maxVal));
      canvas.drawLine(Offset(leftPad, y), Offset(size.width, y), gridPaint);
      textPainter.text = TextSpan(
        text: '$val',
        style: AppTextTheme.style(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(0, y - 6));
    }

    final bars = [
      ('All Time', 1228.02, '1228.02', AppColors.chartGray),
      ('Planned Downtime', 1228.02, '-1228.02', AppColors.chartCyan),
      ('Available Time', 0.0, '0', AppColors.chartGray),
      ('Unplanned Loss', 0.0, '0', AppColors.chartRed),
      ('Perf. Loss', 0.0, '0', AppColors.warningAmber),
      ('Quality Loss', 0.0, '0', AppColors.chartRed),
      ('Unplanned Var.', 0.0, '0', AppColors.chartGreen),
      ('Perf. Variance', 35.0, '-22.6', AppColors.textSubtle),
      ('Quality Variance', 12.0, '-0.12', AppColors.textSubtle),
    ];

    final slotW = chartWidth / bars.length;
    final barW = slotW * 0.65;

    for (int i = 0; i < bars.length; i++) {
      final (label, heightVal, displayVal, color) = bars[i];
      final h = (heightVal / maxVal) * chartHeight;
      final x = leftPad + (i * slotW) + (slotW - barW) / 2;
      final y = chartHeight - h;

      if (h > 0) {
        canvas.drawRect(Rect.fromLTWH(x, y, barW, h), Paint()..color = color);
      }

      // Value label
      textPainter.text = TextSpan(
        text: displayVal,
        style: AppTextTheme.style(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          x + (barW - textPainter.width) / 2,
          h > 30 ? y + (h / 2) - 6 : chartHeight - h - 13,
        ),
      );

      // X-axis label
      textPainter.text = TextSpan(
        text: label,
        style: AppTextTheme.style(
          fontSize: 8,
          color: AppColors.textSlate,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x + (barW - textPainter.width) / 2, chartHeight + 6),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
