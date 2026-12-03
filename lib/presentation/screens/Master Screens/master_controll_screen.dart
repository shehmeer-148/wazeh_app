import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../domain/models/master_module_item.dart';
import '../../widgets/master_module_card.dart';
import 'equipment_screen.dart';
import 'factory_area_screen.dart';
import 'factories_screen.dart';
import 'groups_screen.dart';
import 'operator_screen.dart';
import 'products_screens.dart';
import 'shift_screen.dart';
import 'tools_screen.dart';

class MasterDataHubScreen extends StatelessWidget {
  const MasterDataHubScreen({super.key});

  static const routeName = '/master-data';

  static const List<MasterModuleItem> _modules = [
    // Plant Structure
    MasterModuleItem(
      title: 'Factories',
      subtitle: 'Plants, currencies & kW rates',
      countBadge: '7 Active',
      icon: Icons.factory_outlined,
      category: 'Plant Structure',
    ),
    MasterModuleItem(
      title: 'Groups',
      subtitle: 'Floors, lines & machine clusters',
      countBadge: '12 Groups',
      icon: Icons.workspaces_outline,
      category: 'Plant Structure',
    ),
    MasterModuleItem(
      title: 'Factory Area',
      subtitle: 'Physical zones & bays',
      countBadge: '9 Zones',
      icon: Icons.location_on_outlined,
      category: 'Plant Structure',
    ),
    MasterModuleItem(
      title: 'Departments',
      subtitle: 'Operational divisions',
      countBadge: '5 Depts',
      icon: Icons.apartment_rounded,
      category: 'Plant Structure',
    ),

    // Assets & Workforce
    MasterModuleItem(
      title: 'Equipments',
      subtitle: 'Machines, cavities & cycle specs',
      countBadge: '19 Units',
      icon: Icons.precision_manufacturing_outlined,
      category: 'Assets & Workforce',
    ),
    MasterModuleItem(
      title: 'Shifts',
      subtitle: 'Morning, evening & night schedules',
      countBadge: '3 Shifts',
      icon: Icons.access_time_rounded,
      category: 'Assets & Workforce',
    ),
    MasterModuleItem(
      title: 'Operators',
      subtitle: 'Floor staff & shift assignments',
      countBadge: '24 Staff',
      icon: Icons.engineering_outlined,
      category: 'Assets & Workforce',
    ),
    MasterModuleItem(
      title: 'Tracking Devices',
      subtitle: 'IoT gateways & PLC nodes',
      countBadge: '19 Online',
      icon: Icons.sensors_rounded,
      category: 'Assets & Workforce',
    ),

    // Production & Quality
    MasterModuleItem(
      title: 'Tools',
      subtitle: 'Molds, dies & cavity configs',
      countBadge: '14 Tools',
      icon: Icons.build_outlined,
      category: 'Production & Quality',
    ),
    MasterModuleItem(
      title: 'Products',
      subtitle: 'SKUs, batches & target rates',
      countBadge: '18 SKUs',
      icon: Icons.inventory_2_outlined,
      category: 'Production & Quality',
    ),
    MasterModuleItem(
      title: 'Downtime Reasons',
      subtitle: 'Maintenance & stop codes',
      countBadge: '11 Codes',
      icon: Icons.timer_off_outlined,
      category: 'Production & Quality',
    ),
    MasterModuleItem(
      title: 'Rejection Reasons',
      subtitle: 'Scrap & defect classifications',
      countBadge: '8 Codes',
      icon: Icons.report_problem_outlined,
      category: 'Production & Quality',
    ),
  ];

  void _onModuleTap(BuildContext context, MasterModuleItem module) {
    if (module.title == 'Factories') {
      Navigator.pushNamed(context, FactoriesMasterScreen.routeName);
      return;
    }
    if (module.title == 'Groups') {
      Navigator.pushNamed(context, GroupsMasterScreen.routeName);
      return;
    }
    if (module.title == 'Shifts') {
      Navigator.pushNamed(context, ShiftsMasterScreen.routeName);
      return;
    }
    if (module.title == 'Equipments') {
      Navigator.pushNamed(context, EquipmentsMasterScreen.routeName);
      return;
    }
    if (module.title == 'Tools') {
      Navigator.pushNamed(context, ToolsMasterScreen.routeName);
      return;
    }
    if (module.title == 'Products') {
      Navigator.pushNamed(context, ProductsMasterScreen.routeName);
      return;
    }
    if (module.title == 'Factory Area') {
      Navigator.pushNamed(context, FactoryAreaMasterScreen.routeName);
      return;
    }
    if (module.title == 'Operators') {
      Navigator.pushNamed(context, OperatorsMasterScreen.routeName);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.statusWarning,
        content: Text('${module.title} setup is not available yet.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const categories = [
      'Plant Structure',
      'Assets & Workforce',
      'Production & Quality',
    ];

    return Scaffold(
      backgroundColor: AppColors.panelBackground,
      appBar: AppBar(
        backgroundColor: AppColors.dashboardNavy,
        foregroundColor: AppColors.textWhite,
        elevation: 0,
        title: Text(
          'Master Data Setup',
          style: AppTextTheme.style(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppColors.textWhite,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
        children: [
          for (final category in categories) ...[
            MasterCategoryHeading(title: category),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _modules.where((m) => m.category == category).length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.28,
              ),
              itemBuilder: (context, idx) {
                final item = _modules
                    .where((m) => m.category == category)
                    .toList()[idx];
                return MasterModuleCard(
                  item: item,
                  onTap: () => _onModuleTap(context, item),
                );
              },
            ),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}
