import 'package:coordina/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Coordina home screen renders dashboard and navigates tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Branding & welcome message
    expect(find.text('COORDINA'), findsOneWidget);
    expect(find.text('Welcome back, Coordinator'), findsOneWidget);

    // Dashboard metrics
    expect(find.text('Total Festivals'), findsOneWidget);
    expect(find.text('Volunteers'), findsOneWidget);
    expect(find.text('Pending Needs'), findsOneWidget);
    expect(find.text('Upcoming Events'), findsOneWidget);

    // Module cards
    expect(find.text('Festival Plans'), findsOneWidget);
    expect(find.text('People'), findsWidgets);
    expect(find.text('Needs'), findsOneWidget);
    expect(find.text('Journal'), findsOneWidget);

    // Bottom navigation tabs
    await tester.tap(find.text('Festivals'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Plan schedules, venues, stage timings, and upcoming celebrations across your community.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Manage your coordinator profile, theme preferences, and app settings.',
      ),
      findsOneWidget,
    );
  });
}
