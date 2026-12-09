// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wazeh_app/main.dart';
import 'package:wazeh_app/presentation/screens/login_screen.dart';
import 'package:wazeh_app/presentation/screens/signup_screen.dart';
import 'package:wazeh_app/presentation/screens/master_data/master_control_screen.dart';
import 'package:wazeh_app/presentation/widgets/shared_widgets/sub_tab_bottom_sheet_selector.dart';

void main() {
  testWidgets('sub-tab selector shows options in a bottom sheet', (
    WidgetTester tester,
  ) async {
    String? selectedTab;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SubTabBottomSheetSelector(
            title: 'Select view',
            tabs: const ['Current view', 'Another view'],
            activeTab: 'Current view',
            onSelected: (tab) => selectedTab = tab,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Current view'));
    await tester.pumpAndSettle();
    expect(find.text('Select view'), findsOneWidget);

    await tester.tap(find.text('Another view'));
    await tester.pumpAndSettle();
    expect(selectedTab, 'Another view');
  });

  testWidgets('dashboard opens Equipment Efficiency from bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Factory Dashboard'), findsWidgets);
    await tester.tap(find.text('Equipment Efficiency').last);
    await tester.pumpAndSettle();

    expect(find.text('Wazah-EE — Efficiency'), findsOneWidget);
  });

  testWidgets('dashboard tabs preserve state and handle back safely', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Energy'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      1,
    );
    expect(find.text('Support'), findsOneWidget);

    await tester.tap(find.text('Wazah-Energy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('123-Energy'));
    await tester.pumpAndSettle();
    expect(find.text('123-Energy — Energy'), findsOneWidget);

    await tester.tap(find.text('Jobs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Energy'));
    await tester.pumpAndSettle();
    expect(find.text('123-Energy — Energy'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      0,
    );
    expect(find.text('Factory Dashboard'), findsWidgets);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Factory Dashboard'), findsWidgets);

    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      3,
    );
    expect(find.text('Reports are not available yet.'), findsOneWidget);
  });

  testWidgets('secondary page back returns to the selected dashboard tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Energy'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Master Data'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Master Data Setup'), findsOneWidget);
    expect(find.text('Support'), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Wazah-Energy — Energy'), findsOneWidget);
    expect(find.text('Support'), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      1,
    );

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Master Data'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Wazah-Energy — Energy'), findsOneWidget);
  });

  testWidgets('factory dashboard shows its KPI cards and charts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Factory Dashboard'), findsOneWidget);
    expect(find.text('Overall Equipment Effectiveness (OEE)'), findsOneWidget);
    expect(find.text('Running Machines'), findsOneWidget);
    expect(find.text('Units Produced'), findsOneWidget);
    expect(find.text('ANALYSIS REPORTS'), findsOneWidget);
    expect(find.text('Energy Consumption'), findsOneWidget);
    expect(find.text('Availability'), findsWidgets);
    expect(find.text('Productive Time'), findsOneWidget);
  });

  testWidgets('login opens dashboard and dashboard opens Energy', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();
    expect(find.text('Factory Dashboard'), findsWidgets);

    await tester.tap(find.text('Energy'));
    await tester.pumpAndSettle();
    expect(find.text('Wazah-Energy — Energy'), findsOneWidget);
  });

  testWidgets('Jobs bottom navigation opens the Job Dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jobs'));
    await tester.pumpAndSettle();

    expect(find.text('Wazah-Job — Job Dashboard'), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('drawers navigate between dashboard, Energy, and equipment', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: find.byType(Drawer), matching: find.text('Energy')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Wazah-Energy — Energy'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Equipment Efficiency'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Wazah-EE — Efficiency'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Factory Dashboard'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Factory Dashboard'), findsWidgets);
  });

  testWidgets('dashboard drawer opens Equipment Efficiency', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Equipment Efficiency').last);
    await tester.pumpAndSettle();

    expect(find.text('Wazah-EE — Efficiency'), findsOneWidget);
  });

  testWidgets('login and signup screens navigate between each other', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    unawaited(
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed(LoginScreen.routeName),
    );
    await tester.pumpAndSettle();

    expect(find.text('Log In'), findsNWidgets(2));
    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);

    await tester.ensureVisible(find.text('Already have an account? Sign in'));
    await tester.tap(find.text('Already have an account? Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Log In'), findsNWidgets(2));
  });

  testWidgets('signup validates form input', (WidgetTester tester) async {
    await tester.pumpWidget(const WazehFactoryApp());
    unawaited(
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed(SignupScreen.routeName),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Register Account'));
    await tester.tap(find.text('Register Account'));
    await tester.pumpAndSettle();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Enter a valid email'), findsOneWidget);
  });

  testWidgets('master data sidebar opens factory setup', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WazehFactoryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log In'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Master Data'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Master Data Setup'), findsOneWidget);

    await tester.tap(find.text('Factories'));
    await tester.pumpAndSettle();
    expect(find.text('Master Data • Search by factory name'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Add New Factory'));
    await tester.pumpAndSettle();
    expect(find.text('ADD FACTORY'), findsOneWidget);
  });

  testWidgets('master control opens the five new setup screens', (
    WidgetTester tester,
  ) async {
    const destinations = [
      (
        'Groups',
        'Master Data • Search by group name/factory',
        'Add New Group',
        'ADD GROUP',
      ),
      (
        'Shifts',
        'Master Data • Search by shift name',
        'Add New Shift',
        'ADD SHIFT',
      ),
      (
        'Equipments',
        'Master Data • Search by equipment name/device id',
        'Add New Equipment',
        'ADD EQUIPMENT',
      ),
      (
        'Tools',
        'Master Data • Search by Tool Name/Factory',
        'Add New Tool',
        'ADD TOOL',
      ),
      (
        'Products',
        'Master Data • Search by product name/factory',
        'Add New Product',
        'ADD PRODUCT',
      ),
      (
        'Factory Area',
        'Master Data • Search by factory area',
        'Add Factory Area',
        'ADD FACTORY AREA',
      ),
      (
        'Operators',
        'Master Data • Search by operator Id/ Name',
        'Add New Operator',
        'ADD OPERATOR',
      ),
    ];

    for (final (module, screenTitle, addButton, formTitle) in destinations) {
      await tester.pumpWidget(const WazehFactoryApp());
      unawaited(
        tester
            .state<NavigatorState>(find.byType(Navigator))
            .pushNamed(MasterDataHubScreen.routeName),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text(module),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(module));
      await tester.pumpAndSettle();
      expect(find.text(screenTitle), findsOneWidget);

      final addButtonFinder = find.widgetWithText(ElevatedButton, addButton);
      await tester.ensureVisible(addButtonFinder);
      await tester.tap(addButtonFinder);
      await tester.pumpAndSettle();
      expect(find.text(formTitle), findsOneWidget);
      Navigator.of(tester.element(find.text(formTitle))).pop();
      await tester.pumpAndSettle();
    }
  });
}
