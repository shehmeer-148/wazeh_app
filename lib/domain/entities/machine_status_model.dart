class MachineStatusModel {
  final String id;
  final String duration;
  final String status;
  final bool autoClose;
  final double shiftOee;
  final double availability;
  final double performance;
  final double quality;
  final int toolCavity;
  final int actualCavity;
  final int costedSec;
  final int actualAvgSec;
  final int lastCycleSec;
  final String product;
  final double progressPct;
  final int producedUnits;
  final int targetUnits;
  final bool isMaintenance;

  MachineStatusModel({
    required this.id,
    required this.duration,
    required this.status,
    required this.autoClose,
    required this.shiftOee,
    required this.availability,
    required this.performance,
    required this.quality,
    required this.toolCavity,
    required this.actualCavity,
    required this.costedSec,
    required this.actualAvgSec,
    required this.lastCycleSec,
    required this.product,
    required this.progressPct,
    required this.producedUnits,
    required this.targetUnits,
    required this.isMaintenance,
  });
}
