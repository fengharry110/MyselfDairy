class Tag {
  final int? id;
  final String name;
  final String color;
  final DateTime createdAt;
  final int usageCount;

  Tag({
    this.id,
    required this.name,
    this.color = '#4ECDC4',
    required this.createdAt,
    this.usageCount = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'created_at': createdAt.toIso8601String(),
      'usage_count': usageCount,
    };
  }

  factory Tag.fromMap(Map<String, dynamic> map) {
    return Tag(
      id: map['id'] as int?,
      name: map['name'] as String,
      color: map['color'] as String? ?? '#4ECDC4',
      createdAt: DateTime.parse(map['created_at'] as String),
      usageCount: map['usage_count'] as int? ?? 0,
    );
  }

  Tag copyWith({
    int? id,
    String? name,
    String? color,
    DateTime? createdAt,
    int? usageCount,
  }) {
    return Tag(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      usageCount: usageCount ?? this.usageCount,
    );
  }
}
