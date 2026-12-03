import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import 'Master Screens/master_controll_screen.dart';
import 'energy_dashboard_screen.dart';
import 'equipment_efficiency_screen.dart';
import 'factory_dashboard_screen.dart';
import 'job_dashboard_screen.dart';

class DashboardShell extends StatefulWidget {
  const DashboardShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late int _selectedIndex = widget.initialIndex;
  bool _isDrawerOpen = false;

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
    if (index == 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reports are not available yet.')),
      );
    }
  }

  void _handleBack(bool didPop) {
    if (didPop || _selectedIndex == 0) return;
    setState(() => _selectedIndex = 0);
  }

  void _navigateFromDrawer(String destination) {
    switch (destination) {
      case 'Factory Dashboard':
        _selectTab(0);
      case 'Equipment Efficiency':
        _selectTab(4);
      case 'Energy':
        _selectTab(1);
      case 'Job Dashboard':
        _selectTab(2);
      case 'Master Data':
        Navigator.pushNamed(context, MasterDataHubScreen.routeName);
      case 'Reports':
      case 'Power BI Reports':
      case 'Maintenance':
      case 'Operations':
      case 'Quality Assurance':
      case 'Resource Tracking':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$destination is not available yet.')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabChildren = [
      FactoryDashboardScreen(onOpenDrawer: _openDrawer),
      EnergyDashboardScreen(onOpenDrawer: _openDrawer),
      JobDashboardScreen(onOpenDrawer: _openDrawer),
      EquipmentEfficiencyScreen(onOpenDrawer: _openDrawer),
    ];

    return PopScope<void>(
      canPop: _isDrawerOpen,
      onPopInvokedWithResult: (didPop, _) => _handleBack(didPop),
      child: Scaffold(
        key: _scaffoldKey,
        onDrawerChanged: (isOpened) {
          setState(() => _isDrawerOpen = isOpened);
        },
        drawer: _buildNavigationDrawer(),
        body: IndexedStack(
          sizing: StackFit.expand,
          index: switch (_selectedIndex) {
            4 => 3,
            3 => 0,
            _ => _selectedIndex,
          },
          children: tabChildren,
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
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectTab,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFF070B52).withValues(alpha: 0.12),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard, color: Color(0xFF070B52)),
              label: 'Overview',
            ),
            NavigationDestination(
              icon: Icon(Icons.bolt_outlined),
              selectedIcon: Icon(Icons.bolt, color: Color(0xFF070B52)),
              label: 'Energy',
            ),
            NavigationDestination(
              icon: Icon(Icons.work_outline),
              selectedIcon: Icon(Icons.work, color: Color(0xFF070B52)),
              label: 'Jobs',
            ),
            NavigationDestination(
              icon: Icon(Icons.assessment_outlined),
              selectedIcon: Icon(Icons.assessment, color: Color(0xFF070B52)),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: Icon(Icons.speed_outlined),
              selectedIcon: Icon(Icons.speed, color: Color(0xFF070B52)),
              label: 'Equipment Efficiency',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationDrawer() {
    const navItems = [
      ('Factory Dashboard', Icons.dashboard_rounded, 0),
      ('Equipment Efficiency', Icons.speed_rounded, 4),
      ('Energy', Icons.bolt_rounded, 1),
      ('Job Dashboard', Icons.work_outline_rounded, 2),
      ('Reports', Icons.bar_chart_rounded, 3),
      ('Master Data', Icons.storage_rounded, -1),
      ('Power BI Reports', Icons.analytics_outlined, -1),
      ('Maintenance', Icons.build_outlined, -1),
      ('Operations', Icons.settings_suggest_outlined, -1),
      ('Quality Assurance', Icons.verified_outlined, -1),
      ('Resource Tracking', Icons.location_on_outlined, -1),
    ];

    return Drawer(
      backgroundColor: AppColors.primaryNavy,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: Center(
                      child: Image.asset(
                        'images/wazeh_drawer_logo.png',
                        height: 125,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerLeft,
                      ),
                    ),
                  ),
                  const Text(
                    'WAZEH',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const Text(
                    'Clarity . Verity . Fidelity',
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white12, height: 1),
            Expanded(
              child: ListView.builder(
                itemCount: navItems.length,
                itemBuilder: (context, index) {
                  final item = navItems[index];
                  final selected = item.$3 == _selectedIndex;
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: Material(
                      color: selected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          item.$2,
                          color: selected
                              ? const Color(0xFF070B52)
                              : Colors.white70,
                          size: 20,
                        ),
                        title: Text(
                          item.$1,
                          style: TextStyle(
                            color: selected
                                ? const Color(0xFF070B52)
                                : Colors.white,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          _navigateFromDrawer(item.$1);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
