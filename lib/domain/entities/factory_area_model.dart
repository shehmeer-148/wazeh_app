class FactoryAreaModel {
  const FactoryAreaModel({
    required this.id,
    required this.factory,
    required this.areaName,
    required this.networkId,
    this.length = '',
    this.width = '',
  });

  final String id;
  final String factory;
  final String areaName;
  final String networkId;
  final String length;
  final String width;
}
