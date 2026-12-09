class GroupModel {
  const GroupModel({
    required this.id,
    required this.groupName,
    required this.factory,
    this.description = '',
    required this.updatedOn,
  });

  final String id;
  final String groupName;
  final String factory;
  final String description;
  final String updatedOn;

  GroupModel copyWith({
    String? id,
    String? groupName,
    String? factory,
    String? description,
    String? updatedOn,
  }) {
    return GroupModel(
      id: id ?? this.id,
      groupName: groupName ?? this.groupName,
      factory: factory ?? this.factory,
      description: description ?? this.description,
      updatedOn: updatedOn ?? this.updatedOn,
    );
  }
}
