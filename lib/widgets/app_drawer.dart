
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../utils/app_constants.dart';

class AppDrawer extends StatelessWidget {
  final int selectedIndex;

  const AppDrawer({
    super.key,
    required this.selectedIndex,
  });

  static const List<String> _titles = [
    'Dashboard',
    'Transactions',
    'Budget',
    'Settings',
  ];

  static const List<IconData> _icons = [
    Icons.dashboard_outlined,
    Icons.swap_horiz_rounded,
    Icons.account_balance_wallet_outlined,
    Icons.settings_outlined,
  ];

  static const List<String> _routes = [
    '/',
    '/transactions',
    '/budget',
    '/settings',
  ];

  void _navigate(BuildContext context, int index) {
    Navigator.pop(context);

    if (index == selectedIndex) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      _routes[index],
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primary,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 28, 16, 30),
              child: Row(
                children: [
                  const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.appName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'Smart money management',
                        style: TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'MENU',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(_titles.length, (index) {
              final selected = selectedIndex == index;

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 3,
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  selected: selected,
                  selectedTileColor: Colors.white.withValues(alpha: 0.12),
                  leading: Icon(
                    _icons[index],
                    color: selected
                        ? Colors.white
                        : const Color(0xFFCBD5E1),
                  ),
                  title: Text(
                    _titles[index],
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : const Color(0xFFCBD5E1),
                      fontSize: 13,
                      fontWeight: selected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                  onTap: () => _navigate(context, index),
                ),
              );
            }),
            const Spacer(),
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person_outline,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Account',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Personal Finance',
                        style: TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
