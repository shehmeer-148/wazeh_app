import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';

import '../../data/datasources/job_dashboard_data_source.dart';
import '../../domain/models/job_machine_model.dart';
import '../widgets/job_dashboard_widgets.dart';
import '../widgets/sub_tab_bottom_sheet_selector.dart';
import 'Master Screens/master_controll_screen.dart';
import 'energy_dashboard_screen.dart';
import 'equipment_efficiency_screen.dart';
import 'factory_dashboard_screen.dart';

class JobDashboardScreen extends StatefulWidget {
  const JobDashboardScreen({super.key});

  static const routeName = '/jobs';

  @override
  State<JobDashboardScreen> createState() => _JobDashboardScreenState();
}

class _JobDashboardScreenState extends State<JobDashboardScreen> {
  final JobDashboardDataSource _dataSource = JobDashboardDataSource();
  String _activeSubTab = JobDashboardDataSource.subTabs.first;
  String _selectedState = 'All';

  List<JobMachineModel> get _filteredMachines {
    final machines = _dataSource.getMachines();
    if (_selectedState == 'Running') {
      return machines.where((machine) => machine.isRunning).toList();
    }
    if (_selectedState == 'Maintenance') {
      return machines.where((machine) => machine.isMaintenance).toList();
    }
    return machines;
  }

  @override
  Widget build(BuildContext context) {
    final machines = _filteredMachines;

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      drawer: JobDashboardNavigationDrawer(
        tabs: JobDashboardDataSource.subTabs,
        activeTab: _activeSubTab,
        onFactoryDashboardSelected: () => Navigator.pushReplacementNamed(
          context,
          FactoryDashboardScreen.routeName,
        ),
        onEquipmentEfficiencySelected: () => Navigator.pushReplacementNamed(
          context,
          EquipmentEfficiencyScreen.routeName,
        ),
        onEnergySelected: () => Navigator.pushReplacementNamed(
          context,
          EnergyDashboardScreen.routeName,
        ),
        onMasterDataSelected: () => Navigator.pushReplacementNamed(
          context,
          MasterDataHubScreen.routeName,
        ),
        onJobSubTabSelected: (tab) {
          setState(() => _activeSubTab = tab);
          Navigator.pop(context);
        },
      ),
      appBar: AppBar(
        backgroundColor: AppColors.dashboardNavy,
        foregroundColor: AppColors.textWhite,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$_activeSubTab — Job Dashboard',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Production orders, schedules & target tracking',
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
            title: 'Select job view',
            tabs: JobDashboardDataSource.subTabs,
            activeTab: _activeSubTab,
            onSelected: (tab) => setState(() => _activeSubTab = tab),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 88),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const JobDashboardSummaryStrip(),
                  const SizedBox(height: 14),
                  JobDashboardControlsCard(
                    selectedState: _selectedState,
                    onStateChanged: (state) =>
                        setState(() => _selectedState = state),
                  ),
                  const SizedBox(height: 14),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: machines.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return JobMachineCard(machine: machines[index]);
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
