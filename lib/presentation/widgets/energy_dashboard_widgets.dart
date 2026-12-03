import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

class EnergySummaryStrip extends StatelessWidget {
  const EnergySummaryStrip({super.key});

  @override
  Widget build(BuildContext context) => _buildTopEnergySummaryStrip();

  Widget _buildTopEnergySummaryStrip() {
    final kpis = [
      (
        'Runtime Energy Cost',
        '\$ 762.68',
        Icons.bolt_rounded,
        AppColors.dashboardOrange,
      ),
      (
        'Downtime Energy Cost',
        '\$ 0.4',
        Icons.power_off_outlined,
        AppColors.errorRed,
      ),
      (
        'Total Energy Cost',
        '\$ 763.08',
        Icons.attach_money_rounded,
        AppColors.dashboardNavy,
      ),
      ('KWh', '59.57', Icons.electric_meter_outlined, AppColors.successGreen),
      (
        'Avg. Runtime KWh/kg',
        '0.019',
        Icons.speed_rounded,
        AppColors.chartBlue,
      ),
      (
        'Avg. Overall KWh/kg',
        '0.017',
        Icons.analytics_outlined,
        AppColors.chartPurple,
      ),
    ];

    return SizedBox(
      height: 82,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: kpis.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = kpis[index];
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
                    Icon(item.$3, size: 15, color: item.$4),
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
                    color: item.$4,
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

class EnergyControlsCard extends StatelessWidget {
  final bool isShiftEnergy;
  final String selectedState;
  final ValueChanged<bool> onShiftEnergyChanged;
  final ValueChanged<String> onStateChanged;

  const EnergyControlsCard({
    super.key,
    required this.isShiftEnergy,
    required this.selectedState,
    required this.onShiftEnergyChanged,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) => _buildControlsAndLegendCard();

  Widget _buildControlsAndLegendCard() {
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
          // Row 1: Quick Navigation Shortcuts (Job Dashboard & OEE Dashboard)
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.dashboardNavy,
                    foregroundColor: AppColors.textWhite,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.work_outline_rounded, size: 16),
                  label: Text(
                    'Job Dashboard',
                    style: AppTextTheme.style(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.dashboardNavy,
                    foregroundColor: AppColors.textWhite,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.speed_rounded, size: 16),
                  label: Text(
                    'OEE Dashboard',
                    style: AppTextTheme.style(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Row 2: Shift Energy / Job Energy Toggle + State Dropdown
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.dashboardNavy),
                  ),
                  child: Row(
                    children: [
                      _buildEnergyModeButton('Shift Energy', true),
                      _buildEnergyModeButton('Job Energy', false),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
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
                            color: AppColors.textDark,
                          ),
                          items: ['All', 'Active Shift', 'No Data']
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (val) => onStateChanged(val!),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Row 3: Threshold Legend Dots
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: const [
              _ThresholdLegendDot(
                label: 'Upto 1.3 kWh/kg',
                color: AppColors.chartGreen,
              ),
              _ThresholdLegendDot(
                label: 'Between 1.3 and 1.5 kWh/kg',
                color: AppColors.warningAmber,
              ),
              _ThresholdLegendDot(
                label: 'Above 1.5 kWh/kg',
                color: AppColors.errorRed,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEnergyModeButton(String label, bool isShift) {
    final active = isShiftEnergy == isShift;
    return Expanded(
      child: GestureDetector(
        onTap: () => onShiftEnergyChanged(isShift),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? AppColors.dashboardOrange : AppColors.textWhite,
            borderRadius: BorderRadius.horizontal(
              left: isShift ? const Radius.circular(7) : Radius.zero,
              right: !isShift ? const Radius.circular(7) : Radius.zero,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextTheme.style(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: active ? AppColors.textWhite : AppColors.dashboardNavy,
            ),
          ),
        ),
      ),
    );
  }
}

class EnergyMachineCard extends StatelessWidget {
  final MachineEnergyModel machine;

  const EnergyMachineCard({super.key, required this.machine});

  @override
  Widget build(BuildContext context) => _buildMachineEnergyCard(machine);

  Widget _buildMachineEnergyCard(MachineEnergyModel m) {
    // Top border color based on threshold (all current machines are <= 1.3 kWh/kg -> teal/green)
    final topBorderColor = m.overallKwhPerKg > 1.5
        ? AppColors.errorRed
        : m.overallKwhPerKg >= 1.3
        ? AppColors.warningAmber
        : AppColors.chartGreen;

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
          // Top Efficiency Accent Line
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: topBorderColor,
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
                // Header: Machine ID & Total Energy Consumed
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      m.id,
                      style: AppTextTheme.style(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.dashboardOrange,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${_formatEnergyNum(m.energyConsumedKwh)} kW/h',
                          style: AppTextTheme.style(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.dashboardOrange,
                          ),
                        ),
                        Text(
                          'Energy Consumed',
                          style: AppTextTheme.style(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.dashboardOrange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Shift Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: m.hasData
                        ? AppColors.indigoSurface
                        : AppColors.mutedSurface,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    m.shiftStatus,
                    style: AppTextTheme.style(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: m.hasData
                          ? AppColors.dashboardNavy
                          : AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Runtime Energy vs Downtime Energy Split
                Row(
                  children: [
                    Expanded(
                      child: _buildEnergyCostColumn(
                        kwh: '${_formatEnergyNum(m.runtimeKwh)} kWh',
                        label: 'Runtime Energy',
                        cost: '\$ ${_formatEnergyNum(m.runtimeCost)}',
                      ),
                    ),
                    Container(width: 1, height: 44, color: AppColors.border),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 14),
                        child: _buildEnergyCostColumn(
                          kwh: '${_formatEnergyNum(m.downtimeKwh)} kWh',
                          label: 'Downtime Energy',
                          cost: '\$ ${_formatEnergyNum(m.downtimeCost)}',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Energy Cost/kWh Highlight Bar
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.mutedSurface,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Energy Cost/kWh:',
                        style: AppTextTheme.style(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.dashboardNavy,
                        ),
                      ),
                      Text(
                        '\$ ${_formatEnergyNum(m.energyCostPerKwh)}',
                        style: AppTextTheme.style(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.dashboardNavy,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Runtime kWh/kg vs Overall kWh/kg
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _formatEnergyNum(m.runtimeKwhPerKg),
                            style: AppTextTheme.style(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                          Text(
                            'Runtime kWh/kg',
                            style: AppTextTheme.style(
                              fontSize: 10.5,
                              color: AppColors.textSubtle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _formatEnergyNum(m.overallKwhPerKg),
                              style: AppTextTheme.style(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDark,
                              ),
                            ),
                            Text(
                              'Overall kWh/kg',
                              style: AppTextTheme.style(
                                fontSize: 10.5,
                                color: AppColors.textSubtle,
                              ),
                            ),
                          ],
                        ),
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

  Widget _buildEnergyCostColumn({
    required String kwh,
    required String label,
    required String cost,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          kwh,
          style: AppTextTheme.style(
            fontSize: 10.5,
            color: AppColors.textSubtle,
          ),
        ),
        Text(
          label,
          style: AppTextTheme.style(
            fontSize: 10.5,
            color: AppColors.textSubtle,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          cost,
          style: AppTextTheme.style(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.dashboardNavy,
          ),
        ),
      ],
    );
  }
}

class EnergyNavigationDrawer extends StatelessWidget {
  final List<String> tabs;
  final String activeTab;
  final ValueChanged<String> onSelected;
  final VoidCallback onFactoryDashboardSelected;
  final VoidCallback onEquipmentEfficiencySelected;
  final VoidCallback onMasterDataSelected;

  const EnergyNavigationDrawer({
    super.key,
    required this.tabs,
    required this.activeTab,
    required this.onSelected,
    required this.onFactoryDashboardSelected,
    required this.onEquipmentEfficiencySelected,
    required this.onMasterDataSelected,
  });

  @override
  Widget build(BuildContext context) => _buildNavigationDrawer(context);

  Widget _buildNavigationDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.dashboardNavy,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WAZEH',
                    style: AppTextTheme.style(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: AppColors.textWhite,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    'Clarity . Verity . Fidelity',
                    style: AppTextTheme.style(
                      fontSize: 11,
                      color: AppColors.textWhite60,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.textWhite12),
            ListTile(
              leading: const Icon(
                Icons.dashboard_rounded,
                color: AppColors.textWhite70,
              ),
              title: Text(
                'Factory Dashboard',
                style: AppTextTheme.style(
                  fontSize: 13,
                  color: AppColors.textWhite,
                ),
              ),
              onTap: onFactoryDashboardSelected,
            ),
            ListTile(
              leading: const Icon(
                Icons.speed_rounded,
                color: AppColors.textWhite70,
              ),
              title: Text(
                'Equipment Efficiency',
                style: AppTextTheme.style(
                  fontSize: 13,
                  color: AppColors.textWhite,
                ),
              ),
              onTap: onEquipmentEfficiencySelected,
            ),
            ListTile(
              leading: const Icon(
                Icons.storage_rounded,
                color: AppColors.textWhite70,
              ),
              title: Text(
                'Master Data',
                style: AppTextTheme.style(
                  fontSize: 13,
                  color: AppColors.textWhite,
                ),
              ),
              onTap: onMasterDataSelected,
            ),
            Theme(
              data: Theme.of(context)
                  .copyWith(dividerColor: AppColors.transparent),
              child: ExpansionTile(
                initiallyExpanded: true,
                collapsedIconColor: AppColors.textWhite,
                iconColor: AppColors.textWhite,
                leading: const Icon(
                  Icons.bolt_rounded,
                  color: AppColors.textWhite,
                ),
                title: Text(
                  'Energy',
                  style: AppTextTheme.style(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textWhite,
                  ),
                ),
                children: tabs.map((sub) {
                  final selected = sub == activeTab;
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.textWhite
                          : AppColors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Material(
                      color: AppColors.transparent,
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          Icons.bolt_outlined,
                          size: 18,
                          color: selected
                              ? AppColors.dashboardNavy
                              : AppColors.textWhite70,
                        ),
                        title: Text(
                          sub,
                          style: AppTextTheme.style(
                            fontSize: 12.5,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: selected
                                ? AppColors.dashboardNavy
                                : AppColors.textWhite,
                          ),
                        ),
                        onTap: () {
                          onSelected(sub);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.work_outline_rounded,
                color: AppColors.textWhite70,
              ),
              title: Text(
                'Job Dashboard',
                style: AppTextTheme.style(
                  fontSize: 13,
                  color: AppColors.textWhite,
                ),
              ),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(
                Icons.bar_chart_rounded,
                color: AppColors.textWhite70,
              ),
              title: Text(
                'Reports',
                style: AppTextTheme.style(
                  fontSize: 13,
                  color: AppColors.textWhite,
                ),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThresholdLegendDot extends StatelessWidget {
  final String label;
  final Color color;

  const _ThresholdLegendDot({required this.label, required this.color});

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
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}

String _formatEnergyNum(double val) {
  if (val == 0) return '0';
  return val.toString();
}

class MachineEnergyModel {
  final String id;
  final double energyConsumedKwh;
  final String shiftStatus;
  final bool hasData;
  final double runtimeKwh;
  final double runtimeCost;
  final double downtimeKwh;
  final double downtimeCost;
  final double energyCostPerKwh;
  final double runtimeKwhPerKg;
  final double overallKwhPerKg;

  MachineEnergyModel({
    required this.id,
    required this.energyConsumedKwh,
    required this.shiftStatus,
    required this.hasData,
    required this.runtimeKwh,
    required this.runtimeCost,
    required this.downtimeKwh,
    required this.downtimeCost,
    required this.energyCostPerKwh,
    required this.runtimeKwhPerKg,
    required this.overallKwhPerKg,
  });
}
