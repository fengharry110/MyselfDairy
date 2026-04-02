class DiaryEntry {
  final int? id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? folderId;
  final List<String> tags;
  final String? mood;
  final List<String> images;

  DiaryEntry({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.folderId,
    this.tags = const [],
    this.mood,
    this.images = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'folder_id': folderId,
      'tags': tags.join(','),
      'mood': mood,
      'images': images.join(','),
    };
  }

  factory DiaryEntry.fromMap(Map<String, dynamic> map) {
    return DiaryEntry(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
      folderId: map['folder_id'] as int?,
      tags: (map['tags'] as String? ?? '').isEmpty 
          ? [] 
          : (map['tags'] as String).split(','),
      mood: map['mood'] as String?,
      images: (map['images'] as String? ?? '').isEmpty 
          ? [] 
          : (map['images'] as String).split(','),
    );
  }

  DiaryEntry copyWith({
    int? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? folderId,
    List<String>? tags,
    String? mood,
    List<String>? images,
  }) {
    return DiaryEntry(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      folderId: folderId ?? this.folderId,
      tags: tags ?? this.tags,
      mood: mood ?? this.mood,
      images: images ?? this.images,
    );
  }
}
