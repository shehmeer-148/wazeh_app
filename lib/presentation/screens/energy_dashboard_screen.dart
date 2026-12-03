import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

import 'equipment_efficiency_screen.dart';
import 'factory_dashboard_screen.dart';
import '../widgets/energy_dashboard_widgets.dart';
import '../widgets/sub_tab_bottom_sheet_selector.dart';
import 'Master Screens/master_controll_screen.dart';

class EnergyDashboardScreen extends StatefulWidget {
  const EnergyDashboardScreen({super.key});

  static const routeName = '/energy';

  @override
  State<EnergyDashboardScreen> createState() => _EnergyDashboardScreenState();
}

class _EnergyDashboardScreenState extends State<EnergyDashboardScreen> {
  String _activeSubTab = 'Wazah-Energy';
  bool _isShiftEnergy = true; // true = Shift Energy, false = Job Energy
  String _selectedState = 'All';

  final List<String> _energySubTabs = [
    'Wazah-Energy',
    '123-Energy',
    'Test-Desc-Energy',
    'Test-Energy',
    'Wazah_pakistan-Energy',
    'Hh-Energy',
  ];

  final List<MachineEnergyModel> _machines = [
    MachineEnergyModel(
      id: 'M1',
      energyConsumedKwh: 0.83,
      shiftStatus: 'Evening Shift',
      hasData: true,
      runtimeKwh: 0.17,
      runtimeCost: 230.4,
      downtimeKwh: 0.66,
      downtimeCost: 0.05,
      energyCostPerKwh: 0.08,
      runtimeKwhPerKg: 0.0,
      overallKwhPerKg: 0.0003,
    ),
    MachineEnergyModel(
      id: 'M2',
      energyConsumedKwh: 19.58,
      shiftStatus: 'Evening Shift',
      hasData: true,
      runtimeKwh: 17.41,
      runtimeCost: 72.0,
      downtimeKwh: 2.17,
      downtimeCost: 0.17,
      energyCostPerKwh: 0.08,
      runtimeKwhPerKg: 0.0169,
      overallKwhPerKg: 0.0218,
    ),
    MachineEnergyModel(
      id: 'M3',
      energyConsumedKwh: 19.58,
      shiftStatus: 'Evening Shift',
      hasData: true,
      runtimeKwh: 18.41,
      runtimeCost: 38.36,
      downtimeKwh: 1.17,
      downtimeCost: 0.09,
      energyCostPerKwh: 0.08,
      runtimeKwhPerKg: 0.036,
      overallKwhPerKg: 0.0408,
    ),
    MachineEnergyModel(
      id: 'M4',
      energyConsumedKwh: 19.58,
      shiftStatus: 'Evening Shift',
      hasData: true,
      runtimeKwh: 18.41,
      runtimeCost: 421.92,
      downtimeKwh: 1.17,
      downtimeCost: 0.09,
      energyCostPerKwh: 0.08,
      runtimeKwhPerKg: 0.0033,
      overallKwhPerKg: 0.0037,
    ),
    MachineEnergyModel(
      id: 'M9',
      energyConsumedKwh: 0.0,
      shiftStatus: 'No data in current shift',
      hasData: false,
      runtimeKwh: 0.0,
      runtimeCost: 0.0,
      downtimeKwh: 0.0,
      downtimeCost: 0.0,
      energyCostPerKwh: 0.0,
      runtimeKwhPerKg: 0.0,
      overallKwhPerKg: 0.0,
    ),
    MachineEnergyModel(
      id: 'M10',
      energyConsumedKwh: 0.0,
      shiftStatus: 'No data in current shift',
      hasData: false,
      runtimeKwh: 0.0,
      runtimeCost: 0.0,
      downtimeKwh: 0.0,
      downtimeCost: 0.0,
      energyCostPerKwh: 0.0,
      runtimeKwhPerKg: 0.0,
      overallKwhPerKg: 0.0,
    ),
    MachineEnergyModel(
      id: 'M11',
      energyConsumedKwh: 0.0,
      shiftStatus: 'No data in current shift',
      hasData: false,
      runtimeKwh: 0.0,
      runtimeCost: 0.0,
      downtimeKwh: 0.0,
      downtimeCost: 0.0,
      energyCostPerKwh: 0.0,
      runtimeKwhPerKg: 0.0,
      overallKwhPerKg: 0.0,
    ),
    MachineEnergyModel(
      id: '544',
      energyConsumedKwh: 0.0,
      shiftStatus: 'No data in current shift',
      hasData: false,
      runtimeKwh: 0.0,
      runtimeCost: 0.0,
      downtimeKwh: 0.0,
      downtimeCost: 0.0,
      energyCostPerKwh: 0.0,
      runtimeKwhPerKg: 0.0,
      overallKwhPerKg: 0.0,
    ),
    MachineEnergyModel(
      id: 'M15',
      energyConsumedKwh: 0.0,
      shiftStatus: 'No data in current shift',
      hasData: false,
      runtimeKwh: 0.0,
      runtimeCost: 0.0,
      downtimeKwh: 0.0,
      downtimeCost: 0.0,
      energyCostPerKwh: 0.0,
      runtimeKwhPerKg: 0.0,
      overallKwhPerKg: 0.0,
    ),
  ];

  List<MachineEnergyModel> get _filteredMachines {
    if (_selectedState == 'Active Shift') {
      return _machines.where((m) => m.hasData).toList();
    }
    if (_selectedState == 'No Data') {
      return _machines.where((m) => !m.hasData).toList();
    }
    return _machines;
  }

  @override
  Widget build(BuildContext context) {
    final visibleMachines = _filteredMachines;

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      drawer: EnergyNavigationDrawer(
        tabs: _energySubTabs,
        activeTab: _activeSubTab,
        onSelected: (tab) => setState(() => _activeSubTab = tab),
        onFactoryDashboardSelected: () => Navigator.pushReplacementNamed(
          context,
          FactoryDashboardScreen.routeName,
        ),
        onEquipmentEfficiencySelected: () => Navigator.pushReplacementNamed(
          context,
          EquipmentEfficiencyScreen.routeName,
        ),
        onMasterDataSelected: () => Navigator.pushReplacementNamed(
          context,
          MasterDataHubScreen.routeName,
        ),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.dashboardNavy,
        foregroundColor: AppColors.textWhite,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$_activeSubTab — Energy',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Live Energy Dashboard based on current shift',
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
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.dashboardNavy,
              content: Text(
                'Connecting to WAZEH Support...',
                style: AppTextTheme.style(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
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
            title: 'Select energy view',
            tabs: _energySubTabs,
            activeTab: _activeSubTab,
            onSelected: (tab) => setState(() => _activeSubTab = tab),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 88),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EnergySummaryStrip(),
                  const SizedBox(height: 14),
                  EnergyControlsCard(
                    isShiftEnergy: _isShiftEnergy,
                    selectedState: _selectedState,
                    onShiftEnergyChanged: (value) =>
                        setState(() => _isShiftEnergy = value),
                    onStateChanged: (value) =>
                        setState(() => _selectedState = value),
                  ),
                  const SizedBox(height: 14),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: visibleMachines.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return EnergyMachineCard(machine: visibleMachines[index]);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
