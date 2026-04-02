class Folder {
  final int? id;
  final String name;
  final String? description;
  final DateTime createdAt;
  final int? parentId;
  final String color;
  final String icon;

  Folder({
    this.id,
    required this.name,
    this.description,
    required this.createdAt,
    this.parentId,
    this.color = '#FF6B6B',
    this.icon = 'folder',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'created_at': createdAt.toIso8601String(),
      'parent_id': parentId,
      'color': color,
      'icon': icon,
    };
  }

  factory Folder.fromMap(Map<String, dynamic> map) {
    return Folder(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      parentId: map['parent_id'] as int?,
      color: map['color'] as String? ?? '#FF6B6B',
      icon: map['icon'] as String? ?? 'folder',
    );
  }

  Folder copyWith({
    int? id,
    String? name,
    String? description,
    DateTime? createdAt,
    int? parentId,
    String? color,
    String? icon,
  }) {
    return Folder(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      parentId: parentId ?? this.parentId,
      color: color ?? this.color,
      icon: icon ?? this.icon,
    );
  }
}
