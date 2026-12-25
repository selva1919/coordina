import 'package:material_ui/material_ui.dart';

import '../screens/app_shell.dart';
import '../screens/placeholder_screen.dart';
import '../theme/app_theme.dart';

/// Named route constants for Coordina's centralized navigation system.
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String festivals = '/festivals';
  static const String people = '/people';
  static const String profile = '/profile';
  static const String needs = '/needs';
  static const String journal = '/journal';
  static const String notifications = '/notifications';
}

/// Centralized route generator and navigation helpers for Coordina.
class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppShell(initialIndex: 0),
        );
      case AppRoutes.festivals:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppShell(initialIndex: 1),
        );
      case AppRoutes.people:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppShell(initialIndex: 2),
        );
      case AppRoutes.profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppShell(initialIndex: 3),
        );
      case AppRoutes.needs:
        return MaterialPageRoute<void>(
          settings: settings,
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
        );
      case AppRoutes.journal:
        return MaterialPageRoute<void>(
          settings: settings,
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
        );
      case AppRoutes.notifications:
        return MaterialPageRoute<void>(
          settings: settings,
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
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppShell(initialIndex: 0),
        );
    }
  }

  static Future<T?> pushNamed<T>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.of(context).pushNamed<T>(routeName, arguments: arguments);
  }

  static void pop<T>(BuildContext context, [T? result]) {
    Navigator.of(context).pop<T>(result);
  }
}
