/// Category tag for a festival journal entry.
enum JournalCategory {
  update,
  issue,
  milestone,
  debrief,
}

/// Domain model representing a field note or debrief in the Festival Journal.
class Journal {
  const Journal({
    required this.id,
    required this.festivalId,
    required this.title,
    required this.content,
    required this.authorName,
    required this.createdAt,
    this.category = JournalCategory.update,
    this.tags = const [],
  });

  final String id;
  final String festivalId;
  final String title;
  final String content;
  final String authorName;
  final DateTime createdAt;
  final JournalCategory category;
  final List<String> tags;

  Journal copyWith({
    String? id,
    String? festivalId,
    String? title,
    String? content,
    String? authorName,
    DateTime? createdAt,
    JournalCategory? category,
    List<String>? tags,
  }) {
    return Journal(
      id: id ?? this.id,
      festivalId: festivalId ?? this.festivalId,
      title: title ?? this.title,
      content: content ?? this.content,
      authorName: authorName ?? this.authorName,
      createdAt: createdAt ?? this.createdAt,
      category: category ?? this.category,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'festivalId': festivalId,
    'title': title,
    'content': content,
    'authorName': authorName,
    'createdAt': createdAt.toIso8601String(),
    'category': category.name,
    'tags': tags,
  };

  factory Journal.fromJson(Map<String, dynamic> json) => Journal(
    id: json['id'] as String,
    festivalId: json['festivalId'] as String,
    title: json['title'] as String,
    content: json['content'] as String? ?? '',
    authorName: json['authorName'] as String? ?? 'Coordinator',
    createdAt: DateTime.parse(json['createdAt'] as String),
    category: JournalCategory.values.firstWhere(
      (value) => value.name == json['category'],
      orElse: () => JournalCategory.update,
    ),
    tags: List<String>.from(json['tags'] as List<dynamic>? ?? const []),
  );
}
