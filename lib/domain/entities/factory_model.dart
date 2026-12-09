class FactoryModel {
  const FactoryModel({
    required this.id,
    required this.name,
    required this.currency,
    required this.timeZone,
    required this.costPerKw,
    this.description = '',
    this.availabilityTarget = 0,
    this.performanceTarget = 0,
    this.qualityTarget = 0,
    this.oeeTarget = 0,
    this.sortOrder = '',
    this.factoryType = 'Manufacturing',
    this.createdBy = 'Shehmeer Abid',
  });

  final String id;
  final String name;
  final String currency;
  final String timeZone;
  final double costPerKw;
  final String description;
  final double availabilityTarget;
  final double performanceTarget;
  final double qualityTarget;
  final double oeeTarget;
  final String sortOrder;
  final String factoryType;
  final String createdBy;

  FactoryModel copyWith({
    String? id,
    String? name,
    String? currency,
    String? timeZone,
    double? costPerKw,
    String? description,
    double? availabilityTarget,
    double? performanceTarget,
    double? qualityTarget,
    double? oeeTarget,
    String? sortOrder,
    String? factoryType,
    String? createdBy,
  }) {
    return FactoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      currency: currency ?? this.currency,
      timeZone: timeZone ?? this.timeZone,
      costPerKw: costPerKw ?? this.costPerKw,
      description: description ?? this.description,
      availabilityTarget: availabilityTarget ?? this.availabilityTarget,
      performanceTarget: performanceTarget ?? this.performanceTarget,
      qualityTarget: qualityTarget ?? this.qualityTarget,
      oeeTarget: oeeTarget ?? this.oeeTarget,
      sortOrder: sortOrder ?? this.sortOrder,
      factoryType: factoryType ?? this.factoryType,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}
