/// Lifecycle status of a coordinated festival.
enum FestivalStatus {
  planning,
  active,
  completed,
  archived,
}

/// Domain model representing a festival managed in Coordina.
class Festival {
  const Festival({
    required this.id,
    required this.name,
    required this.venue,
    required this.startDate,
    required this.endDate,
    required this.description,
    this.status = FestivalStatus.planning,
    this.volunteerIds = const [],
    this.targetBudget = 0,
  });

  final String id;
  final String name;
  final String venue;
  final DateTime startDate;
  final DateTime endDate;
  final String description;
  final FestivalStatus status;
  final List<String> volunteerIds;
  final double targetBudget;

  Festival copyWith({
    String? id,
    String? name,
    String? venue,
    DateTime? startDate,
    DateTime? endDate,
    String? description,
    FestivalStatus? status,
    List<String>? volunteerIds,
    double? targetBudget,
  }) {
    return Festival(
      id: id ?? this.id,
      name: name ?? this.name,
      venue: venue ?? this.venue,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
      status: status ?? this.status,
      volunteerIds: volunteerIds ?? this.volunteerIds,
      targetBudget: targetBudget ?? this.targetBudget,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'venue': venue,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'description': description,
    'status': status.name,
    'volunteerIds': volunteerIds,
    'targetBudget': targetBudget,
  };

  factory Festival.fromJson(Map<String, dynamic> json) => Festival(
    id: json['id'] as String,
    name: json['name'] as String,
    venue: json['venue'] as String,
    startDate: DateTime.parse(json['startDate'] as String),
    endDate: DateTime.parse(json['endDate'] as String),
    description: json['description'] as String? ?? '',
    status: FestivalStatus.values.firstWhere(
      (value) => value.name == json['status'],
      orElse: () => FestivalStatus.planning,
    ),
    volunteerIds: List<String>.from(
      json['volunteerIds'] as List<dynamic>? ?? const [],
    ),
    targetBudget: (json['targetBudget'] as num?)?.toDouble() ?? 0,
  );
}
