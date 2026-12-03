import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

import '../../data/datasources/equipment_efficiency_data_source.dart';
import '../../domain/models/machine_status_model.dart';
import '../providers/equipment_efficiency_provider.dart';
import '../widgets/equipment_efficiency_widgets.dart';
import '../widgets/sub_tab_bottom_sheet_selector.dart';
import 'energy_dashboard_screen.dart';
import 'factory_dashboard_screen.dart';
import 'Master Screens/master_controll_screen.dart';

class EquipmentEfficiencyScreen extends StatefulWidget {
  const EquipmentEfficiencyScreen({super.key});

  static const routeName = '/equipment-efficiency';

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
          drawer: _buildDrawer(),
          appBar: AppBar(
            backgroundColor: AppColors.dashboardNavy,
            foregroundColor: AppColors.textWhite,
            elevation: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_provider.activeSubTab} — Efficiency',
                  style: AppTextTheme.style(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textWhite,
                  ),
                ),
                Text(
                  'Current shift & running job per machine',
                  style: AppTextTheme.style(
                    fontSize: 11,
                    color: AppColors.textWhite70,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded),
                onPressed: () {},
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.dashboardOrange,
                  child: Text(
                    'S',
                    style: AppTextTheme.style(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {},
            backgroundColor: AppColors.dashboardOrange,
            foregroundColor: AppColors.textWhite,
            icon: const Icon(Icons.support_agent_rounded),
            label: Text(
              'Support',
              style: AppTextTheme.style(
                fontWeight: FontWeight.w600,
                color: AppColors.textWhite,
              ),
            ),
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

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: AppColors.dashboardNavy,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              child: Text(
                'WAZEH',
                style: AppTextTheme.style(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textWhite,
                  letterSpacing: 1.5,
                ),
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
              onTap: () => Navigator.pushReplacementNamed(
                context,
                FactoryDashboardScreen.routeName,
              ),
            ),
            Theme(
              data: Theme.of(context)
                  .copyWith(dividerColor: AppColors.transparent),
              child: ExpansionTile(
                initiallyExpanded: true,
                collapsedIconColor: AppColors.textWhite,
                iconColor: AppColors.textWhite,
                leading: const Icon(
                  Icons.speed_rounded,
                  color: AppColors.textWhite,
                ),
                title: Text(
                  'Equipment Efficiency',
                  style: AppTextTheme.style(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textWhite,
                  ),
                ),
                children: _provider.subTabs.map((sub) {
                  final selected = sub == _provider.activeSubTab;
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
                          sub.contains('Shift') || sub.contains('Trend')
                              ? Icons.trending_up_rounded
                              : Icons.settings_outlined,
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
                          _provider.selectSubTab(sub);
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
                Icons.bolt_rounded,
                color: AppColors.textWhite70,
              ),
              title: Text(
                'Energy',
                style: AppTextTheme.style(
                  fontSize: 13,
                  color: AppColors.textWhite,
                ),
              ),
              onTap: () => Navigator.pushReplacementNamed(
                context,
                EnergyDashboardScreen.routeName,
              ),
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
              onTap: () => Navigator.pushReplacementNamed(
                context,
                MasterDataHubScreen.routeName,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
