class ProductModel {
  const ProductModel({
    required this.id,
    required this.productName,
    required this.productCode,
    required this.factory,
    required this.measurementUnit,
    required this.tool,
    this.costedUnitTime = 0,
    required this.weightGrams,
    this.noOfOperators = 1,
    this.description = '',
  });

  final String id;
  final String productName;
  final String productCode;
  final String factory;
  final String measurementUnit;
  final String tool;
  final double costedUnitTime;
  final double weightGrams;
  final int noOfOperators;
  final String description;
}
