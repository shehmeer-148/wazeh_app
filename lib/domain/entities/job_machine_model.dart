class JobMachineModel {
  const JobMachineModel({
    required this.id,
    required this.status,
    required this.isMaintenance,
    required this.workOrder,
    required this.isRunning,
    required this.product,
    required this.quantity,
    required this.estStart,
    required this.estComp,
    required this.planStart,
    required this.planComp,
    required this.jobOee,
    required this.production,
    required this.rejection,
    required this.balance,
    required this.jobId,
    required this.priority,
    required this.scheduleStatus,
  });

  final String id;
  final String status;
  final bool isMaintenance;
  final String workOrder;
  final bool isRunning;
  final String product;
  final int quantity;
  final String estStart;
  final String estComp;
  final String planStart;
  final String planComp;
  final double jobOee;
  final int production;
  final int rejection;
  final int balance;
  final String jobId;
  final int priority;
  final String scheduleStatus;
}
