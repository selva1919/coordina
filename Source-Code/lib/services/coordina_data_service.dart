import 'package:material_ui/material_ui.dart';

import '../models/dashboard_models.dart';
import '../models/festival.dart';
import '../models/journal.dart';
import '../models/need.dart';
import '../models/volunteer.dart';
import '../theme/app_theme.dart';
import '../utilities/date_formatter.dart';

/// Local in-memory data service backing Coordina's dashboard and domain models.
class CoordinaDataService {
  CoordinaDataService._();

  static final List<Festival> sampleFestivals = [
    Festival(
      id: 'fest-1',
      name: 'Lights & Lanterns Opening Night',
      venue: 'Main Courtyard',
      startDate: DateTime(2026, 12, 29),
      endDate: DateTime(2026, 12, 30),
      description: 'Annual lantern lighting ceremony and stage performances.',
      status: FestivalStatus.active,
      volunteerIds: const ['vol-1', 'vol-2'],
      targetBudget: 85000,
    ),
    Festival(
      id: 'fest-2',
      name: 'Heritage Food & Crafts Pavilion',
      venue: 'East Grounds',
      startDate: DateTime(2027, 1, 3),
      endDate: DateTime(2027, 1, 4),
      description: 'Regional cuisine stalls and artisan workshops.',
      status: FestivalStatus.planning,
      volunteerIds: const ['vol-2'],
      targetBudget: 54000,
    ),
    Festival(
      id: 'fest-3',
      name: 'Winter Acoustic Stage Setup',
      venue: 'Amphitheatre',
      startDate: DateTime(2027, 1, 8),
      endDate: DateTime(2027, 1, 9),
      description: 'Evening acoustic sessions and community choir showcase.',
      status: FestivalStatus.planning,
      volunteerIds: const ['vol-1'],
      targetBudget: 42000,
    ),
  ];

  static const List<Volunteer> sampleVolunteers = [
    Volunteer(
      id: 'vol-1',
      fullName: 'Ananya Nair',
      role: 'Stage Lead',
      phone: '+91 98765 43210',
      email: 'ananya.nair@example.com',
      team: 'Production',
      availability: VolunteerAvailability.assigned,
      assignedFestivalIds: ['fest-1', 'fest-3'],
    ),
    Volunteer(
      id: 'vol-2',
      fullName: 'Rohan Menon',
      role: 'Logistics Coordinator',
      phone: '+91 98765 11223',
      email: 'rohan.menon@example.com',
      team: 'Operations',
      availability: VolunteerAvailability.assigned,
      assignedFestivalIds: ['fest-1', 'fest-2'],
    ),
  ];

  static final List<Need> sampleNeeds = [
    Need(
      id: 'need-1',
      festivalId: 'fest-1',
      title: 'LED Lantern Strings',
      category: 'Decor',
      quantity: 25,
      unit: 'sets',
      priority: NeedPriority.urgent,
      status: NeedStatus.pending,
      assignedToVolunteerId: 'vol-2',
      dueDate: DateTime(2026, 12, 28),
    ),
    Need(
      id: 'need-2',
      festivalId: 'fest-2',
      title: 'Folding Canopy Tents',
      category: 'Shelter',
      quantity: 8,
      unit: 'units',
      priority: NeedPriority.high,
      status: NeedStatus.inProgress,
      assignedToVolunteerId: 'vol-2',
      dueDate: DateTime(2027, 1, 2),
    ),
  ];

  static final List<Journal> sampleJournalEntries = [
    Journal(
      id: 'jrn-1',
      festivalId: 'fest-1',
      title: 'Stage layout walkthrough complete',
      content:
          'Confirmed speaker placement and power routing for the main courtyard.',
      authorName: 'Ananya Nair',
      createdAt: DateTime(2026, 12, 24),
      category: JournalCategory.milestone,
      tags: const ['stage', 'sound'],
    ),
  ];

  /// Returns dashboard summary metrics shown on the Home screen.
  static List<DashboardStat> getDashboardStats() => const [
    DashboardStat(
      label: 'Total Festivals',
      value: '12',
      caption: '+2 active',
      icon: Icons.festival_rounded,
      accentColor: AppColors.royalIndigo,
    ),
    DashboardStat(
      label: 'Volunteers',
      value: '148',
      caption: '92% ready',
      icon: Icons.groups_rounded,
      accentColor: AppColors.tealAccent,
    ),
    DashboardStat(
      label: 'Pending Needs',
      value: '9',
      caption: '3 urgent',
      icon: Icons.inventory_2_rounded,
      accentColor: AppColors.festivalCoral,
    ),
    DashboardStat(
      label: 'Upcoming Events',
      value: '5',
      caption: 'Next in 4d',
      icon: Icons.event_available_rounded,
      accentColor: AppColors.saffronGold,
    ),
  ];

  /// Returns quick-access module cards shown on the Home screen.
  static List<ModuleCardItem> getModuleCards() => const [
    ModuleCardItem(
      title: 'Festival Plans',
      subtitle: 'Timelines, venues & stage schedules',
      badgeText: '12 plans',
      icon: Icons.calendar_month_rounded,
      accentColor: AppColors.royalIndigo,
      routeKey: 'festivals',
    ),
    ModuleCardItem(
      title: 'People',
      subtitle: 'Volunteers, leads & shift rosters',
      badgeText: '148 members',
      icon: Icons.people_alt_rounded,
      accentColor: AppColors.tealAccent,
      routeKey: 'people',
    ),
    ModuleCardItem(
      title: 'Needs',
      subtitle: 'Supplies, equipment & urgent requests',
      badgeText: '9 pending',
      icon: Icons.checklist_rounded,
      accentColor: AppColors.festivalCoral,
      routeKey: 'needs',
    ),
    ModuleCardItem(
      title: 'Journal',
      subtitle: 'Field notes, debriefs & memories',
      badgeText: '24 entries',
      icon: Icons.menu_book_rounded,
      accentColor: AppColors.saffronGold,
      routeKey: 'journal',
    ),
  ];

  /// Returns upcoming festival highlights derived from [sampleFestivals].
  static List<UpcomingEvent> getUpcomingEvents() {
    const volunteerCounts = [34, 22, 18];
    const accents = [
      AppColors.saffronGold,
      AppColors.tealAccent,
      AppColors.royalIndigo,
    ];

    return List<UpcomingEvent>.generate(sampleFestivals.length, (index) {
      final festival = sampleFestivals[index];
      return UpcomingEvent(
        title: festival.name,
        dateLabel: DateFormatter.formatShortDate(festival.startDate),
        location: festival.venue,
        volunteersCount: volunteerCounts[index % volunteerCounts.length],
        accentColor: accents[index % accents.length],
      );
    });
  }
}
