import 'package:flutter/foundation.dart';

class EquipmentEfficiencyProvider extends ChangeNotifier {
  String activeSubTab = 'Wazah-EE';
  String selectedState = 'All';
  String selectedGroup = 'All Groups';
  int viewMode = 0;

  final List<String> subTabs = const [
    'Wazah-EE',
    '123-EE',
    'Test-Desc-EE',
    'Test-EE',
    'Wazah_pakistan-EE',
    'Hh-EE',
    'Equipment Shift',
    'Equipment Trend',
  ];

  void selectSubTab(String value) {
    activeSubTab = value;
    notifyListeners();
  }

  void selectState(String value) {
    selectedState = value;
    notifyListeners();
  }

  void selectGroup(String value) {
    selectedGroup = value;
    notifyListeners();
  }

  void selectViewMode(int value) {
    viewMode = value;
    notifyListeners();
  }
}
