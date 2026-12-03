import 'dart:math' as math;

import 'package:flutter/material.dart';

// ============================================================================
// OEE SUMMARY CARD (TOP WIDGET)
// ============================================================================

class OeeSummaryCard extends StatelessWidget {
  final double oee;
  final double availability;
  final double performance;
  final double quality;
  final String statusText;

  const OeeSummaryCard({
    super.key,
    required this.oee,
    required this.availability,
    required this.performance,
    required this.quality,
    this.statusText = 'Below Target • Fair',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Overall Equipment Effectiveness (OEE)',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 118,
                height: 118,
                child: CustomPaint(
                  painter: _OeeRingPainter(
                    primaryProgress: (oee / 100).clamp(0.0, 1.0),
                    secondaryProgress: ((oee + 14) / 100).clamp(0.0, 1.0),
                    primaryColor: const Color(0xFFF17300),
                    secondaryColor: const Color(0xFF14B8A6),
                    trackColor: const Color(0xFFE5E7EB),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${oee.toStringAsFixed(2)}%',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'OEE',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  children: [
                    _OeeMetricBar(
                      label: 'Availability',
                      value: availability,
                      fillColor: const Color(0xFFF17300),
                      valueColor: const Color(0xFFF17300),
                    ),
                    const SizedBox(height: 14),
                    _OeeMetricBar(
                      label: 'Performance',
                      value: performance,
                      fillColor: const Color(0xFF22A06B),
                      valueColor: const Color(0xFF22A06B),
                    ),
                    const SizedBox(height: 14),
                    _OeeMetricBar(
                      label: 'Quality',
                      value: quality,
                      fillColor: const Color(0xFF06B6D4),
                      valueColor: const Color(0xFF06B6D4),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              statusText,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFFD97706),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OeeMetricBar extends StatelessWidget {
  final String label;
  final double value;
  final Color fillColor;
  final Color valueColor;

  const _OeeMetricBar({
    required this.label,
    required this.value,
    required this.fillColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = (value / 100).clamp(0.0, 1.0);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151),
              ),
            ),
            Text(
              '${value.toStringAsFixed(2)}%',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: valueColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Container(
                  height: 7,
                  width: constraints.maxWidth,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                Container(
                  height: 7,
                  width: constraints.maxWidth * clamped,
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _OeeRingPainter extends CustomPainter {
  final double primaryProgress;
  final double secondaryProgress;
  final Color primaryColor;
  final Color secondaryColor;
  final Color trackColor;

  _OeeRingPainter({
    required this.primaryProgress,
    required this.secondaryProgress,
    required this.primaryColor,
    required this.secondaryColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 9.0;
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final secondaryPaint = Paint()
      ..color = secondaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 0.45
      ..strokeCap = StrokeCap.round;

    final primaryPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    const startAngle = -math.pi / 2;
    canvas.drawArc(
      rect.inflate(4),
      startAngle,
      2 * math.pi * secondaryProgress,
      false,
      secondaryPaint,
    );
    canvas.drawArc(
      rect,
      startAngle,
      2 * math.pi * primaryProgress,
      false,
      primaryPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _OeeRingPainter oldDelegate) {
    return oldDelegate.primaryProgress != primaryProgress ||
        oldDelegate.secondaryProgress != secondaryProgress ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.trackColor != trackColor;
  }
}

// ============================================================================
// 2x2 KPI GRID (SECOND WIDGET)
// ============================================================================

class DashboardKpiGrid extends StatelessWidget {
  final String runningMachines;
  final String runningSubtitle;
  final String unitsProduced;
  final String producedDelta;
  final String scrappedUnits;
  final String rejectionRate;
  final String energyUsed;
  final String energyCost;

  const DashboardKpiGrid({
    super.key,
    this.runningMachines = '11/14',
    this.runningSubtitle = 'Active',
    this.unitsProduced = '58,926',
    this.producedDelta = '+2.4%',
    this.scrappedUnits = '12',
    this.rejectionRate = 'Rejection rate: 0.02%',
    this.energyUsed = '9,538 kWh',
    this.energyCost = 'Cost: \$1,145',
  });

  @override
  Widget build(BuildContext context) {
    final kpiItems = [
      (
        title: 'Running Machines',
        value: runningMachines,
        icon: Icons.precision_manufacturing_outlined,
        badgeColor: const Color(0xFFF17300),
        bottomWidget: Row(
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              runningSubtitle,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF10B981),
              ),
            ),
          ],
        ),
      ),
      (
        title: 'Units Produced',
        value: unitsProduced,
        icon: Icons.inventory_2_outlined,
        badgeColor: const Color(0xFF0B005C),
        bottomWidget: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 11.5),
            children: [
              TextSpan(
                text: producedDelta,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF10B981),
                ),
              ),
              const TextSpan(
                text: ' vs last shift',
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      (
        title: 'Scrapped Units',
        value: scrappedUnits,
        icon: Icons.recycling_rounded,
        badgeColor: const Color(0xFFFACC15),
        bottomWidget: Text(
          rejectionRate,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xFF6B7280),
          ),
        ),
      ),
      (
        title: 'Energy Used',
        value: energyUsed,
        icon: Icons.bolt_rounded,
        badgeColor: const Color(0xFFF17300),
        bottomWidget: Text(
          energyCost,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xFF6B7280),
          ),
        ),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final double aspectRatio = width < 360
            ? 1.5
            : (width < 450 ? 1.45 : 1.55);
        final int crossAxisCount = width > 600 ? 4 : 2;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kpiItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: aspectRatio,
          ),
          itemBuilder: (context, index) {
            final item = kpiItems[index];
            return _KpiMetricCard(
              title: item.title,
              value: item.value,
              icon: item.icon,
              badgeColor: item.badgeColor,
              bottomWidget: item.bottomWidget,
            );
          },
        );
      },
    );
  }
}

class _KpiMetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color badgeColor;
  final Widget bottomWidget;

  const _KpiMetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.badgeColor,
    required this.bottomWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        value,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: bottomWidget,
          ),
        ],
      ),
    );
  }
}
