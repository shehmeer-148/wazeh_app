import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

import '../../domain/entities/machine_status_model.dart';

class EquipmentMachineCard extends StatelessWidget {
  final MachineStatusModel machine;
  final bool compact;

  const EquipmentMachineCard({
    super.key,
    required this.machine,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return compact
        ? _buildCompactMachineTile(machine)
        : _buildDetailedMachineCard(machine);
  }

  Widget _buildDetailedMachineCard(MachineStatusModel m) {
    final statusColor = m.isMaintenance
        ? AppColors.warningAmber
        : AppColors.errorRed;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Status Accent Strip
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(11),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Machine Header Row
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: statusColor.withValues(alpha: 0.14),
                      child: Icon(
                        Icons.settings_rounded,
                        color: statusColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                m.id,
                                style: AppTextTheme.style(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDark,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.mutedSurface,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'AutoClose: ${m.autoClose}',
                                  style: AppTextTheme.style(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${m.duration} - ${m.status}',
                            style: AppTextTheme.style(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'SHIFT OEE',
                          style: AppTextTheme.style(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textSubtle,
                          ),
                        ),
                        Text(
                          '${m.shiftOee == 0 ? '0' : m.shiftOee.toStringAsFixed(2)} %',
                          style: AppTextTheme.style(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            color: m.shiftOee > 0
                                ? AppColors.errorRedDark
                                : AppColors.errorRedDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Availability / Performance / Quality 3-Pill Bar
                Row(
                  children: [
                    _buildApqPill('Availability', m.availability),
                    const SizedBox(width: 6),
                    _buildApqPill('Performance', m.performance),
                    const SizedBox(width: 6),
                    _buildApqPill('Quality', m.quality),
                  ],
                ),
                const SizedBox(height: 12),

                // Cavity & Cycle Time Grid
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.inputBackground,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _buildMetricCell('Tool Cavity', '${m.toolCavity}'),
                          _buildMetricCell(
                            'Actual Cavity',
                            '${m.actualCavity}',
                          ),
                        ],
                      ),
                      const Divider(height: 14, color: AppColors.border),
                      Row(
                        children: [
                          _buildMetricCell('Costed', '${m.costedSec} sec'),
                          _buildMetricCell(
                            'Actual Avg.',
                            '${m.actualAvgSec} sec',
                          ),
                          _buildMetricCell(
                            'Last Cycle',
                            '${m.lastCycleSec} sec',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Product Row
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.mutedSurface,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Product',
                        style: AppTextTheme.style(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textMuted,
                        ),
                      ),
                      Text(
                        m.product,
                        style: AppTextTheme.style(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Progress Bar & Unit Count
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (m.progressPct / 100).clamp(0.0, 1.0),
                    minHeight: 8,
                    backgroundColor: AppColors.border,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.dashboardOrange,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress: ${m.progressPct}%',
                      style: AppTextTheme.style(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                      ),
                    ),
                    Text(
                      '${m.producedUnits} / ${m.targetUnits} units',
                      style: AppTextTheme.style(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactMachineTile(MachineStatusModel m) {
    final statusColor = m.isMaintenance
        ? AppColors.warningAmber
        : AppColors.errorRed;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border(
          left: BorderSide(color: statusColor, width: 4),
          top: const BorderSide(color: AppColors.border),
          right: const BorderSide(color: AppColors.border),
          bottom: const BorderSide(color: AppColors.border),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${m.id} â€¢ ${m.product}',
                  style: AppTextTheme.style(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.errorRedDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${m.duration} - ${m.status}',
                  style: AppTextTheme.style(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'OEE: ${m.shiftOee == 0 ? '0' : m.shiftOee.toStringAsFixed(2)}%',
                style: AppTextTheme.style(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColors.errorRedDark,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '${m.producedUnits}/${m.targetUnits} units',
                style: AppTextTheme.style(
                  fontSize: 11,
                  color: AppColors.textSubtle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildApqPill(String label, double value) {
    final isHealthy = value >= 80.0;
    final bgColor = isHealthy ? AppColors.chartGreen : AppColors.chartRed;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(
              '${value == 0 || value == 100 ? value.toInt() : value.toStringAsFixed(2)}%',
              style: AppTextTheme.style(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTextTheme.style(
                fontSize: 9.5,
                fontWeight: FontWeight.w500,
                color: AppColors.textWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCell(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: AppTextTheme.style(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          Text(
            label,
            style: AppTextTheme.style(
              fontSize: 10,
              color: AppColors.textSubtle,
            ),
          ),
        ],
      ),
    );
  }
}
