class ShiftModel {
  const ShiftModel({
    required this.id,
    required this.name,
    required this.factory,
    required this.beginTime,
    required this.endTime,
    required this.days,
    this.comments = '',
  });

  final String id;
  final String name;
  final String factory;
  final String beginTime;
  final String endTime;
  final List<String> days;
  final String comments;
}
