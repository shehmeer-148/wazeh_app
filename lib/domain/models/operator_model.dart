class OperatorModel {
  const OperatorModel({
    required this.id,
    required this.employeeId,
    required this.jobTitle,
    required this.firstName,
    required this.lastName,
    required this.department,
    required this.factory,
    this.phone = '',
    required this.email,
    this.imageName = '',
  });

  final String id;
  final String employeeId;
  final String jobTitle;
  final String firstName;
  final String lastName;
  final String department;
  final String factory;
  final String phone;
  final String email;
  final String imageName;

  String get fullName => '$firstName $lastName'.trim();
}
