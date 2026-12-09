class MachineEnergyModel {
  final String id;
  final double energyConsumedKwh;
  final String shiftStatus;
  final bool hasData;
  final double runtimeKwh;
  final double runtimeCost;
  final double downtimeKwh;
  final double downtimeCost;
  final double energyCostPerKwh;
  final double runtimeKwhPerKg;
  final double overallKwhPerKg;

  MachineEnergyModel({
    required this.id,
    required this.energyConsumedKwh,
    required this.shiftStatus,
    required this.hasData,
    required this.runtimeKwh,
    required this.runtimeCost,
    required this.downtimeKwh,
    required this.downtimeCost,
    required this.energyCostPerKwh,
    required this.runtimeKwhPerKg,
    required this.overallKwhPerKg,
  });
}
