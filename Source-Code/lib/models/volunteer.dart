/// Availability state for a festival volunteer or lead.
enum VolunteerAvailability {
  available,
  assigned,
  unavailable,
}

/// Domain model representing a volunteer or committee lead in Coordina.
class Volunteer {
  const Volunteer({
    required this.id,
    required this.fullName,
    required this.role,
    required this.phone,
    required this.email,
    this.team = 'General',
    this.availability = VolunteerAvailability.available,
    this.assignedFestivalIds = const [],
  });

  final String id;
  final String fullName;
  final String role;
  final String phone;
  final String email;
  final String team;
  final VolunteerAvailability availability;
  final List<String> assignedFestivalIds;

  Volunteer copyWith({
    String? id,
    String? fullName,
    String? role,
    String? phone,
    String? email,
    String? team,
    VolunteerAvailability? availability,
    List<String>? assignedFestivalIds,
  }) {
    return Volunteer(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      team: team ?? this.team,
      availability: availability ?? this.availability,
      assignedFestivalIds: assignedFestivalIds ?? this.assignedFestivalIds,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'role': role,
    'phone': phone,
    'email': email,
    'team': team,
    'availability': availability.name,
    'assignedFestivalIds': assignedFestivalIds,
  };

  factory Volunteer.fromJson(Map<String, dynamic> json) => Volunteer(
    id: json['id'] as String,
    fullName: json['fullName'] as String,
    role: json['role'] as String,
    phone: json['phone'] as String? ?? '',
    email: json['email'] as String? ?? '',
    team: json['team'] as String? ?? 'General',
    availability: VolunteerAvailability.values.firstWhere(
      (value) => value.name == json['availability'],
      orElse: () => VolunteerAvailability.available,
    ),
    assignedFestivalIds: List<String>.from(
      json['assignedFestivalIds'] as List<dynamic>? ?? const [],
    ),
  );
}
