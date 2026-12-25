/// Urgency level of a festival supply or task need.
enum NeedPriority {
  low,
  medium,
  high,
  urgent,
}

/// Fulfillment state of a festival need.
enum NeedStatus {
  pending,
  inProgress,
  fulfilled,
}

/// Domain model representing a supply, equipment, or logistics need.
class Need {
  const Need({
    required this.id,
    required this.festivalId,
    required this.title,
    required this.category,
    required this.quantity,
    this.unit = 'pcs',
    this.priority = NeedPriority.medium,
    this.status = NeedStatus.pending,
    this.assignedToVolunteerId,
    this.dueDate,
    this.notes = '',
  });

  final String id;
  final String festivalId;
  final String title;
  final String category;
  final int quantity;
  final String unit;
  final NeedPriority priority;
  final NeedStatus status;
  final String? assignedToVolunteerId;
  final DateTime? dueDate;
  final String notes;

  bool get isPending => status != NeedStatus.fulfilled;

  Need copyWith({
    String? id,
    String? festivalId,
    String? title,
    String? category,
    int? quantity,
    String? unit,
    NeedPriority? priority,
    NeedStatus? status,
    String? assignedToVolunteerId,
    DateTime? dueDate,
    String? notes,
  }) {
    return Need(
      id: id ?? this.id,
      festivalId: festivalId ?? this.festivalId,
      title: title ?? this.title,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      assignedToVolunteerId:
          assignedToVolunteerId ?? this.assignedToVolunteerId,
      dueDate: dueDate ?? this.dueDate,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'festivalId': festivalId,
    'title': title,
    'category': category,
    'quantity': quantity,
    'unit': unit,
    'priority': priority.name,
    'status': status.name,
    'assignedToVolunteerId': assignedToVolunteerId,
    'dueDate': dueDate?.toIso8601String(),
    'notes': notes,
  };

  factory Need.fromJson(Map<String, dynamic> json) => Need(
    id: json['id'] as String,
    festivalId: json['festivalId'] as String,
    title: json['title'] as String,
    category: json['category'] as String? ?? 'Logistics',
    quantity: json['quantity'] as int? ?? 1,
    unit: json['unit'] as String? ?? 'pcs',
    priority: NeedPriority.values.firstWhere(
      (value) => value.name == json['priority'],
      orElse: () => NeedPriority.medium,
    ),
    status: NeedStatus.values.firstWhere(
      (value) => value.name == json['status'],
      orElse: () => NeedStatus.pending,
    ),
    assignedToVolunteerId: json['assignedToVolunteerId'] as String?,
    dueDate: json['dueDate'] != null
        ? DateTime.parse(json['dueDate'] as String)
        : null,
    notes: json['notes'] as String? ?? '',
  );
}
