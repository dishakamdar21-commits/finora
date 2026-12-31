
import 'package:material_ui/material_ui.dart';

import 'screens/dashboard/dashboard_screen.dart';
import 'screens/transactions/transaction_list_screen.dart';
import 'screens/budget/budget_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const FinoraApp());
}

class FinoraApp extends StatelessWidget {
  const FinoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Finora',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/transactions': (context) => const TransactionListScreen(),
        '/budget': (context) => const BudgetScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
