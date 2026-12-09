class ToolModel {
  const ToolModel({
    required this.id,
    required this.toolName,
    required this.factory,
    this.description = '',
    required this.toolWeightKg,
    required this.toolCavity,
    required this.measurementUnit,
    required this.costedUnitTime,
    this.location = '',
    this.customer = '',
    this.runnerWeight = 0,
    this.toolShots = 0,
    this.toolLifetimeMaxShots = 0,
    this.comments = '',
    this.manufacturingDate = '',
  });

  final String id;
  final String toolName;
  final String factory;
  final String description;
  final double toolWeightKg;
  final int toolCavity;
  final String measurementUnit;
  final double costedUnitTime;
  final String location;
  final String customer;
  final double runnerWeight;
  final int toolShots;
  final int toolLifetimeMaxShots;
  final String comments;
  final String manufacturingDate;
}
