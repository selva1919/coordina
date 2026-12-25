import 'package:material_ui/material_ui.dart';

import '../services/app_router.dart';
import '../services/coordina_data_service.dart';
import '../theme/app_theme.dart';
import '../utilities/responsive.dart';
import '../widgets/brand_header.dart';
import '../widgets/module_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/upcoming_event_tile.dart';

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

  void _handleModuleTap(BuildContext context, String routeKey) {
    switch (routeKey) {
      case 'festivals':
        onNavigateToTab(1);
      case 'people':
        onNavigateToTab(2);
      case 'needs':
        AppRouter.pushNamed<void>(context, AppRoutes.needs);
      case 'journal':
        AppRouter.pushNamed<void>(context, AppRoutes.journal);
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
        AppRouter.pushNamed<void>(context, AppRoutes.needs);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final stats = CoordinaDataService.getDashboardStats();
    final modules = CoordinaDataService.getModuleCards();
    final upcomingEvents = CoordinaDataService.getUpcomingEvents();

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final int gridColumns = ResponsiveUtils.gridColumns(width);
            final double horizontalPad = ResponsiveUtils.horizontalPadding(
              width,
            );
            final double statAspect = ResponsiveUtils.statAspectRatio(width);
            final double moduleAspect = ResponsiveUtils.moduleAspectRatio(
              width,
            );

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontalPad, 16, horizontalPad, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BrandHeader(
                    coordinatorName: 'Coordinator',
                    onNotificationsTap: () => AppRouter.pushNamed<void>(
                      context,
                      AppRoutes.notifications,
                    ),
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
                    itemCount: stats.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridColumns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: statAspect,
                    ),
                    itemBuilder: (context, index) {
                      return StatCard(
                        stat: stats[index],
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
                    itemCount: modules.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridColumns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: moduleAspect,
                    ),
                    itemBuilder: (context, index) {
                      final module = modules[index];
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
                  for (final event in upcomingEvents) ...[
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
