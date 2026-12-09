import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

import '../../domain/entities/job_machine_model.dart';

class JobDashboardSummaryStrip extends StatelessWidget {
  const JobDashboardSummaryStrip({super.key});

  static const _items = [
    ('Total Jobs', '14', AppColors.textDark, Icons.work_outline_rounded),
    (
      'Most Jobs Machine',
      'M1',
      AppColors.chartBlue,
      Icons.precision_manufacturing_rounded,
    ),
    ('No Jobs Machine', 'M15', AppColors.errorRed, Icons.warning_amber_rounded),
    ('Behind Schedule', '12', AppColors.errorRedDark, Icons.timer_off_rounded),
    ('Ahead Schedule', '2', AppColors.warningAmber, Icons.update_rounded),
    (
      'On Schedule',
      '0',
      AppColors.successGreen,
      Icons.check_circle_outline_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = _items[index];
          return Container(
            width: 148,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: AppColors.textWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow.withValues(alpha: 0.025),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(item.$4, size: 15, color: item.$3),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        item.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextTheme.style(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  item.$2,
                  style: AppTextTheme.style(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: item.$3,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class JobDashboardControlsCard extends StatelessWidget {
  const JobDashboardControlsCard({
    super.key,
    required this.selectedState,
    required this.onStateChanged,
  });

  final String selectedState;
  final ValueChanged<String> onStateChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  icon: Icons.speed_rounded,
                  label: 'OEE Dashboard',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  icon: Icons.list_alt_rounded,
                  label: 'Unassigned Jobs',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.inputBackground,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'State',
                  style: AppTextTheme.style(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSubtle,
                  ),
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedState,
                    isDense: true,
                    isExpanded: true,
                    style: AppTextTheme.style(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    items: ['All', 'Running', 'Maintenance']
                        .map(
                          (state) => DropdownMenuItem(
                            value: state,
                            child: Text(state),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) onStateChanged(value);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Wrap(
            spacing: 12,
            runSpacing: 6,
            children: [
              _ScheduleLegendDot(
                label: 'On-Schedule',
                color: AppColors.successGreen,
              ),
              _ScheduleLegendDot(
                label: 'Ahead-Schedule',
                color: AppColors.warningAmber,
              ),
              _ScheduleLegendDot(
                label: 'Behind-Schedule',
                color: AppColors.errorRedDark,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionButton({required IconData icon, required String label}) {
    return ElevatedButton.icon(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.dashboardNavy,
        foregroundColor: AppColors.textWhite,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      icon: Icon(icon, size: 16, color: AppColors.textWhite),
      label: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextTheme.style(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textWhite,
        ),
      ),
    );
  }
}

class JobMachineCard extends StatelessWidget {
  const JobMachineCard({super.key, required this.machine});

  final JobMachineModel machine;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (machine.scheduleStatus) {
      'ahead' => AppColors.warningAmber,
      'on' => AppColors.successGreen,
      _ => AppColors.errorRedDark,
    };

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
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: statusColor.withValues(alpha: 0.12),
                      child: Icon(
                        Icons.settings_rounded,
                        color: statusColor,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            machine.id,
                            style: AppTextTheme.style(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                          Text(
                            machine.status,
                            style: AppTextTheme.style(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.more_vert_rounded,
                        size: 18,
                        color: AppColors.textSubtle,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.inputBackground,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          machine.workOrder,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextTheme.style(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.dashboardNavy,
                          ),
                        ),
                      ),
                      Text(
                        machine.isRunning ? 'Running' : 'Stopped',
                        style: AppTextTheme.style(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.dashboardNavy,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Switch(
                        value: machine.isRunning,
                        activeThumbColor: AppColors.successGreen,
                        onChanged: (_) {},
                      ),
                    ],
                  ),
                ),
                if (machine.product != 'N/A') ...[
                  const SizedBox(height: 10),
                  _detailRow('Product:', machine.product),
                  _detailRow('Quantity:', '${machine.quantity}'),
                  _detailRow('Estimated Start:', machine.estStart),
                  _detailRow('Estimated Completion:', machine.estComp),
                  _detailRow('Planned Start:', machine.planStart),
                  _detailRow('Planned Completion:', machine.planComp),
                  _detailRow('Job OEE:', '${machine.jobOee}%'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.mutedSurface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        _productionCell('Production', '${machine.production}'),
                        _productionCell('Rejection', '${machine.rejection}'),
                        _productionCell('Balance', '${machine.balance}'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      _metadata('Job ID', machine.jobId),
                      _metadata(
                        'State',
                        machine.isRunning ? 'Running' : 'Stopped',
                      ),
                      _metadata('Priority', '${machine.priority}'),
                    ],
                  ),
                ] else
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Text(
                        machine.workOrder,
                        style: AppTextTheme.style(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSubtle,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: AppTextTheme.style(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textSubtle,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: AppTextTheme.style(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _productionCell(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: AppTextTheme.style(
              fontSize: 9.5,
              color: AppColors.textSubtle,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextTheme.style(
              fontSize: 9.5,
              color: AppColors.textSubtle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _metadata(String label, String value) {
    return Text(
      '$label: $value',
      style: AppTextTheme.style(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.textSubtle,
      ),
    );
  }
}

class _ScheduleLegendDot extends StatelessWidget {
  const _ScheduleLegendDot({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: AppTextTheme.style(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.textSubtle,
          ),
        ),
      ],
    );
  }
}
