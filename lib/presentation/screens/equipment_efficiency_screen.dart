import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

import '../../core/theme/app_text_theme.dart';
import '../../data/datasources/equipment_efficiency_data_source.dart';
import '../../domain/entities/machine_status_model.dart';
import '../provider/equipment_efficiency_provider.dart';
import '../widgets/shared_widgets/core_dashboard_app_bar.dart';
import '../widgets/equipment_efficiency_widgets.dart';
import '../widgets/shared_widgets/sub_tab_bottom_sheet_selector.dart';

class EquipmentEfficiencyScreen extends StatefulWidget {
  const EquipmentEfficiencyScreen({super.key, this.onOpenDrawer});

  static const routeName = '/equipment-efficiency';

  final VoidCallback? onOpenDrawer;

  @override
  State<EquipmentEfficiencyScreen> createState() =>
      _EquipmentEfficiencyScreenState();
}

class _EquipmentEfficiencyScreenState extends State<EquipmentEfficiencyScreen> {
  final EquipmentEfficiencyProvider _provider = EquipmentEfficiencyProvider();
  final List<MachineStatusModel> _machines = EquipmentEfficiencyDataSource()
      .getMachines();

  List<MachineStatusModel> get _filteredMachines {
    return _machines.where((m) {
      if (_provider.selectedState == 'Powered Off' &&
          m.status != 'Powered Off') {
        return false;
      }
      if (_provider.selectedState == 'Maintenance' &&
          m.status != 'MAINTENANCE') {
        return false;
      }
      if (_provider.selectedState == 'Job Not Started' &&
          m.status != 'Job Not Started') {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _provider,
      builder: (context, _) {
        final machines = _filteredMachines;
        return Scaffold(
          backgroundColor: AppColors.appBackground,
          appBar: CoreDashboardAppBar(
            title: 'Wazeh — Equipment Efficiency',
            subtitle: 'Current shift & running job per machine',
            onOpenDrawer: widget.onOpenDrawer,
            userInitial: 'S',
          ),
          body: Column(
            children: [
              SubTabBottomSheetSelector(
                title: 'Select equipment view',
                tabs: _provider.subTabs,
                activeTab: _provider.activeSubTab,
                onSelected: _provider.selectSubTab,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 88),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTopSummaryStrip(),
                      const SizedBox(height: 14),
                      Text(
                        'Downtime Reason Highlights',
                        style: AppTextTheme.style(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSlateDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildDowntimeHighlightsStrip(),
                      const SizedBox(height: 14),
                      _buildFilterAndActionToolbar(),
                      const SizedBox(height: 14),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: machines.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return EquipmentMachineCard(
                            machine: machines[index],
                            compact: _provider.viewMode != 0,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _provider.dispose();
    super.dispose();
  }

  Widget _buildTopSummaryStrip() {
    final items = [
      ('Total Machines', '11', AppColors.textDark),
      ('Running Machines', '0', AppColors.successGreenDark),
      ('Down Machines', '11', AppColors.errorRedDark),
      ('Overall OEE', '55.02%', AppColors.dashboardNavy),
      ('Overall OEE (Running)', '0.00%', AppColors.textSubtle),
      ('TEEP', '55.02%', AppColors.dashboardNavy),
    ];

    return SizedBox(
      height: 74,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 138,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.textWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.$1,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextTheme.style(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 6),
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

  Widget _buildDowntimeHighlightsStrip() {
    final reasons = [
      ('No Operator', '0'),
      ('Tool Change', '0'),
      ('Maintenance', '2'),
      ('Powered Off', '8'),
      ('No Plan Machine', '0'),
      ('No Job Started', '1'),
    ];

    return SizedBox(
      height: 68,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: reasons.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final reason = reasons[index];
          final count = int.parse(reason.$2);
          return Container(
            width: 122,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.textWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: count > 0 ? AppColors.redSurface : AppColors.border,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  reason.$1,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextTheme.style(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  reason.$2,
                  style: AppTextTheme.style(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: count > 0
                        ? AppColors.errorRedDark
                        : AppColors.textDark,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterAndActionToolbar() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.dashboardNavy,
                  foregroundColor: AppColors.textWhite,
                  minimumSize: const Size(0, 48),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(
                  Icons.work_outline_rounded,
                  size: 16,
                  color: AppColors.textWhite,
                ),
                label: Text(
                  'Job Dashboard',
                  style: AppTextTheme.style(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textWhite,
                  ),
                ),
              ),
              const Spacer(),
              _buildViewToggleButton(Icons.grid_view_rounded, 0),
              const SizedBox(width: 6),
              _buildViewToggleButton(Icons.view_agenda_outlined, 1),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildDropdownFilter(
                  label: 'State',
                  value: _provider.selectedState,
                  items: [
                    'All',
                    'Powered Off',
                    'Maintenance',
                    'Job Not Started',
                  ],
                  onChanged: (val) => _provider.selectState(val!),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildDropdownFilter(
                  label: 'Group',
                  value: _provider.selectedGroup,
                  items: ['All Groups', 'Line A', 'Line B'],
                  onChanged: (val) => _provider.selectGroup(val!),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildViewToggleButton(IconData icon, int mode) {
    final active = _provider.viewMode == mode;
    return InkWell(
      onTap: () => _provider.selectViewMode(mode),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: active ? AppColors.dashboardOrange : AppColors.dashboardNavy,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.textWhite, size: 18),
      ),
    );
  }

  Widget _buildDropdownFilter({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextTheme.style(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textSubtle,
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isDense: true,
              isExpanded: true,
              style: AppTextTheme.style(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
