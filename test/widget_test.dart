
import 'package:flutter_test/flutter_test.dart';
import 'package:finora/main.dart';
import 'package:finora/screens/dashboard/dashboard_screen.dart';

void main() {
  testWidgets('Finora app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const FinoraApp());

    await tester.pump();

    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
