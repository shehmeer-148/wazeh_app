import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

import '../../data/datasources/job_dashboard_data_source.dart';
import '../../domain/entities/job_machine_model.dart';
import '../widgets/shared_widgets/core_dashboard_app_bar.dart';
import '../widgets/job_dashboard_widgets.dart';
import '../widgets/shared_widgets/sub_tab_bottom_sheet_selector.dart';

class JobDashboardScreen extends StatefulWidget {
  const JobDashboardScreen({super.key, this.onOpenDrawer});

  static const routeName = '/jobs';

  final VoidCallback? onOpenDrawer;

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
      appBar: CoreDashboardAppBar(
        title: '$_activeSubTab Dashboard',
        subtitle: 'Orders, schedules & target tracking',
        onOpenDrawer: widget.onOpenDrawer,
        userInitial: 'S',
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
