import 'package:flutter/material.dart';

import 'core/theme/app_text_theme.dart';
import 'presentation/screens/energy_dashboard_screen.dart';
import 'presentation/screens/equipment_efficiency_screen.dart';
import 'presentation/screens/factory_dashboard_screen.dart';
import 'presentation/screens/job_dashboard_screen.dart';
import 'presentation/screens/dashboard_shell.dart';
import 'presentation/screens/auth_screens.dart';
import 'presentation/screens/Master Screens/factories_screen.dart';
import 'presentation/screens/Master Screens/equipment_screen.dart';
import 'presentation/screens/Master Screens/factory_area_screen.dart';
import 'presentation/screens/Master Screens/groups_screen.dart';
import 'presentation/screens/Master Screens/master_controll_screen.dart';
import 'presentation/screens/Master Screens/operator_screen.dart';
import 'presentation/screens/Master Screens/products_screens.dart';
import 'presentation/screens/Master Screens/shift_screen.dart';
import 'presentation/screens/Master Screens/tools_screen.dart';

void main() {
  runApp(const WazehFactoryApp());
}

class WazehFactoryApp extends StatelessWidget {
  const WazehFactoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WAZEH Factory Dashboard',
      debugShowCheckedModeBanner: false,
      theme: AppTextTheme.light,
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignupScreen.routeName: (_) => const SignupScreen(),
        FactoryDashboardScreen.routeName: (_) => const DashboardShell(),
        EquipmentEfficiencyScreen.routeName: (_) =>
            const DashboardShell(initialIndex: 4),
        EnergyDashboardScreen.routeName: (_) =>
            const DashboardShell(initialIndex: 1),
        JobDashboardScreen.routeName: (_) =>
            const DashboardShell(initialIndex: 2),
        MasterDataHubScreen.routeName: (_) => const MasterDataHubScreen(),
        FactoriesMasterScreen.routeName: (_) => const FactoriesMasterScreen(),
        GroupsMasterScreen.routeName: (_) => const GroupsMasterScreen(),
        ShiftsMasterScreen.routeName: (_) => const ShiftsMasterScreen(),
        EquipmentsMasterScreen.routeName: (_) => const EquipmentsMasterScreen(),
        ToolsMasterScreen.routeName: (_) => const ToolsMasterScreen(),
        ProductsMasterScreen.routeName: (_) => const ProductsMasterScreen(),
        FactoryAreaMasterScreen.routeName: (_) =>
            const FactoryAreaMasterScreen(),
        OperatorsMasterScreen.routeName: (_) => const OperatorsMasterScreen(),
      },
      home: const LoginScreen(),
    );
  }
}
