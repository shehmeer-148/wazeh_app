class EquipmentModel {
  const EquipmentModel({
    required this.id,
    required this.equipmentName,
    required this.equipmentType,
    required this.factory,
    required this.group,
    this.setupMinutes = 0,
    this.make = '',
    this.model = '',
    this.year = '',
    this.sortOrder = '',
    this.capacityTonnage = '',
    required this.deviceId,
    this.energyMeterConnected = true,
    this.runtime = '0h 0m',
  });

  final String id;
  final String equipmentName;
  final String equipmentType;
  final String factory;
  final String group;
  final int setupMinutes;
  final String make;
  final String model;
  final String year;
  final String sortOrder;
  final String capacityTonnage;
  final String deviceId;
  final bool energyMeterConnected;
  final String runtime;
}
