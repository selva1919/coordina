import 'package:material_ui/material_ui.dart';

import '../models/dashboard_models.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_header.dart';
import '../widgets/module_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/upcoming_event_tile.dart';
import 'placeholder_screen.dart';

/// Main Coordina home screen with branding, dashboard metrics, module cards,
/// and upcoming festival highlights.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateToTab,
  });

  /// Switches the bottom navigation bar to the specified tab index.
  /// 0 = Home, 1 = Festivals, 2 = People, 3 = Profile.
  final ValueChanged<int> onNavigateToTab;

  static const List<DashboardStat> _stats = [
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

  static const List<ModuleCardItem> _modules = [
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

  static const List<UpcomingEvent> _upcomingEvents = [
    UpcomingEvent(
      title: 'Lights & Lanterns Opening Night',
      dateLabel: 'Dec 29',
      location: 'Main Courtyard',
      volunteersCount: 34,
      accentColor: AppColors.saffronGold,
    ),
    UpcomingEvent(
      title: 'Heritage Food & Crafts Pavilion',
      dateLabel: 'Jan 03',
      location: 'East Grounds',
      volunteersCount: 22,
      accentColor: AppColors.tealAccent,
    ),
    UpcomingEvent(
      title: 'Winter Acoustic Stage Setup',
      dateLabel: 'Jan 08',
      location: 'Amphitheatre',
      volunteersCount: 18,
      accentColor: AppColors.royalIndigo,
    ),
  ];

  void _openNeeds(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const PlaceholderScreen(
          title: 'Needs & Supplies',
          subtitle:
              'Track every pending supply, vendor delivery, and urgent festival request in one place.',
          icon: Icons.checklist_rounded,
          accentColor: AppColors.festivalCoral,
          highlights: [
            'Prioritise urgent equipment and logistics requests',
            'Assign owners and due dates per festival',
            'Mark items received directly from mobile',
          ],
        ),
      ),
    );
  }

  void _openJournal(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const PlaceholderScreen(
          title: 'Festival Journal',
          subtitle:
              'Capture daily coordination logs, quick reflections, and post-event lessons learned.',
          icon: Icons.menu_book_rounded,
          accentColor: AppColors.saffronGold,
          highlights: [
            'Log timeline updates and on-site notes',
            'Tag entries by festival and team',
            'Review past debriefs before the next event',
          ],
        ),
      ),
    );
  }

  void _openNotifications(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const PlaceholderScreen(
          title: 'Notifications',
          subtitle:
              'Stay up to date with volunteer check-ins, urgent needs, and schedule changes.',
          icon: Icons.notifications_active_rounded,
          accentColor: AppColors.royalIndigo,
          highlights: [
            '3 urgent supply requests awaiting approval',
            '12 volunteers confirmed for Opening Night',
            'Stage sound-check shifted by 30 minutes',
          ],
        ),
      ),
    );
  }

  void _handleModuleTap(BuildContext context, String routeKey) {
    switch (routeKey) {
      case 'festivals':
        onNavigateToTab(1);
      case 'people':
        onNavigateToTab(2);
      case 'needs':
        _openNeeds(context);
      case 'journal':
        _openJournal(context);
    }
  }

  void _handleStatTap(BuildContext context, int index) {
    switch (index) {
      case 0:
      case 3:
        onNavigateToTab(1);
      case 1:
        onNavigateToTab(2);
      case 2:
        _openNeeds(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final bool isCompact = width < 360;
            final bool isWide = width >= 600;
            final int gridColumns = isWide ? 4 : 2;
            final double statAspect = isWide
                ? 1.15
                : (isCompact ? 1.08 : 1.24);
            final double moduleAspect = isWide
                ? 0.92
                : (isCompact ? 0.88 : 0.98);

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                isCompact ? 14 : 18,
                16,
                isCompact ? 14 : 18,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BrandHeader(
                    coordinatorName: 'Coordinator',
                    onNotificationsTap: () => _openNotifications(context),
                  ),
                  const SizedBox(height: 24),
                  _SectionHeading(
                    title: 'Overview',
                    trailing: 'Live summary',
                    color: colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _stats.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridColumns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: statAspect,
                    ),
                    itemBuilder: (context, index) {
                      return StatCard(
                        stat: _stats[index],
                        onTap: () => _handleStatTap(context, index),
                      );
                    },
                  ),
                  const SizedBox(height: 26),
                  _SectionHeading(
                    title: 'Explore Coordina',
                    trailing: 'Quick access',
                    color: AppColors.saffronGold,
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _modules.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridColumns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: moduleAspect,
                    ),
                    itemBuilder: (context, index) {
                      final module = _modules[index];
                      return ModuleCard(
                        item: module,
                        onTap: () => _handleModuleTap(context, module.routeKey),
                      );
                    },
                  ),
                  const SizedBox(height: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Upcoming Highlights',
                        style: textTheme.titleLarge?.copyWith(
                          color: colorScheme.onSurface,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      TextButton(
                        onPressed: () => onNavigateToTab(1),
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (final event in _upcomingEvents) ...[
                    UpcomingEventTile(
                      event: event,
                      onTap: () => onNavigateToTab(1),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.trailing,
    required this.color,
  });

  final String title;
  final String trailing;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            trailing,
            style: textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
