import 'package:flutter/material.dart';

import 'screens/dashboard/dashboard_screen.dart';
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
      home: const DashboardScreen(),
    );
  }
}
