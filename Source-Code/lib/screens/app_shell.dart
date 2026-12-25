import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'placeholder_screen.dart';

/// Root navigation shell with Material 3 bottom navigation bar.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.initialIndex = 0,
  });

  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _selectedIndex = widget.initialIndex.clamp(0, 3);

  void _selectTab(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(onNavigateToTab: _selectTab),
      const PlaceholderScreen(
        title: 'Festivals',
        subtitle:
            'Plan schedules, venues, stage timings, and upcoming celebrations across your community.',
        icon: Icons.festival_rounded,
        accentColor: AppColors.royalIndigo,
        showAppBar: false,
        highlights: [
          'Browse active and upcoming festival timelines',
          'Create new events with venue and lead details',
          'Monitor readiness progress at a glance',
        ],
      ),
      const PlaceholderScreen(
        title: 'People',
        subtitle:
            'Coordinate volunteers, team leads, and assigned shifts without spreadsheet chaos.',
        icon: Icons.groups_rounded,
        accentColor: AppColors.tealAccent,
        showAppBar: false,
        highlights: [
          'Directory of volunteers and committee leads',
          'Quick role assignment and shift tracking',
          'Contact and availability overview',
        ],
      ),
      const PlaceholderScreen(
        title: 'Profile',
        subtitle:
            'Manage your coordinator profile, theme preferences, and app settings.',
        icon: Icons.person_rounded,
        accentColor: AppColors.saffronGold,
        showAppBar: false,
        highlights: [
          'Coordinator account and role summary',
          'Notification and display preferences',
          'Export or back up festival data',
        ],
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.festival_outlined),
            selectedIcon: Icon(Icons.festival_rounded),
            label: 'Festivals',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups_rounded),
            label: 'People',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
