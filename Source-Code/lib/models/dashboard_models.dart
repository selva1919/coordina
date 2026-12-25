import 'package:material_ui/material_ui.dart';

/// Represents a single metric tile on the Coordina dashboard.
class DashboardStat {
  const DashboardStat({
    required this.label,
    required this.value,
    required this.caption,
    required this.icon,
    required this.accentColor,
  });

  final String label;
  final String value;
  final String caption;
  final IconData icon;
  final Color accentColor;
}

/// Represents a primary module navigation card on the home screen.
class ModuleCardItem {
  const ModuleCardItem({
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.icon,
    required this.accentColor,
    required this.routeKey,
  });

  final String title;
  final String subtitle;
  final String badgeText;
  final IconData icon;
  final Color accentColor;
  final String routeKey;
}

/// Represents an upcoming festival event highlight shown on the home screen.
class UpcomingEvent {
  const UpcomingEvent({
    required this.title,
    required this.dateLabel,
    required this.location,
    required this.volunteersCount,
    required this.accentColor,
  });

  final String title;
  final String dateLabel;
  final String location;
  final int volunteersCount;
  final Color accentColor;
}
