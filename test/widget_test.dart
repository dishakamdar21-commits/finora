import 'package:flutter_test/flutter_test.dart';

import 'package:finora/main.dart';

void main() {
  testWidgets('Finora app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const FinoraApp());

    expect(find.text('Finora'), findsWidgets);
  });
}