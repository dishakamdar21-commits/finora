
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../widgets/app_drawer.dart';
import '../transactions/transaction_list_screen.dart';
import '../transactions/add_transaction_screen.dart';
import '../budget/budget_screen.dart';
import '../settings/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  static const Color dashboardBg = Color(0xFFF3F8F5);

  void _onSidebarItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TransactionListScreen()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BudgetScreen()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingsScreen()),
        );
        break;
    }
  }

  Future<void> _openAddTransaction() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );

    if (result == true && mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: dashboardBg,

      drawer: const AppDrawer(selectedIndex: 0),

      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          if (MediaQuery.of(context).size.width >= 900) {
            return const SizedBox.shrink();
          }

          return Container(
            decoration: const BoxDecoration(
              color: AppColors.white,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: SafeArea(
              child: BottomNavigationBar(
                currentIndex: _selectedIndex,
                onTap: _onSidebarItemSelected,
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppColors.white,
                selectedItemColor: AppColors.primary,
                unselectedItemColor: AppColors.textLight,
                elevation: 0,
                selectedFontSize: 11,
                unselectedFontSize: 10,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.dashboard_outlined),
                    activeIcon: Icon(Icons.dashboard),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.swap_horiz_outlined),
                    activeIcon: Icon(Icons.swap_horiz),
                    label: 'Transactions',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.account_balance_wallet_outlined),
                    activeIcon: Icon(Icons.account_balance_wallet),
                    label: 'Budget',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.settings_outlined),
                    activeIcon: Icon(Icons.settings),
                    label: 'Settings',
                  ),
                ],
              ),
            ),
          );
        },
      ),

      body: _buildDashboard(
        context,
        isDesktop: MediaQuery.of(context).size.width >= 900,
      ),
    );
  }

  // ================================================================
  // DASHBOARD
  // ================================================================

  Widget _buildDashboard(BuildContext context, {required bool isDesktop}) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 30 : 14,
        vertical: isDesktop ? 20 : 16,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isDesktop ? 1180 : double.infinity,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isDesktop),

              SizedBox(height: isDesktop ? 16 : 18),

              _buildStats(isDesktop),

              SizedBox(height: isDesktop ? 12 : 14),

              _buildMainAnalytics(isDesktop),

              SizedBox(height: isDesktop ? 12 : 14),

              _buildCategoryAndSavings(isDesktop),

              SizedBox(height: isDesktop ? 12 : 14),

              _buildTransactionsAndInsight(isDesktop),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // ================================================================
  // HEADER
  // ================================================================

  Widget _buildHeader(bool isDesktop) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(
              Icons.menu_rounded,
              color: AppColors.primary,
            ),
            tooltip: 'Open menu',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 36,
              minHeight: 36,
            ),
          ),
        ),

        const SizedBox(width: 6),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good evening 👋',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: isDesktop ? 12 : 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Here\'s your money story.',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: isDesktop ? 24 : 21,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 3),
              const Row(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    size: 12,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'September 2026',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        ElevatedButton.icon(
          onPressed: _openAddTransaction,
          icon: const Icon(Icons.add_rounded, size: 17),
          label: Text(isDesktop ? 'Add Transaction' : 'Add'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            elevation: 0,
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 15 : 12,
              vertical: 11,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(11),
            ),
          ),
        ),
      ],
    );
  }

  // ================================================================
  // STATS
  // ================================================================

  Widget _buildStats(bool isDesktop) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900 ? 4 : 2;

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: isDesktop ? 10 : 12,
          mainAxisSpacing: isDesktop ? 10 : 12,
          childAspectRatio: isDesktop ? 2.65 : 1.55,
          children: [
            _statCard(
              title: 'Total Balance',
              amount: '₹24,850',
              change: '+8.2% this month',
              icon: Icons.account_balance_wallet_rounded,
              background: const Color(0xFFE1F2EA),
              foreground: AppColors.emerald,
            ),
            _statCard(
              title: 'Total Income',
              amount: '₹35,000',
              change: '↑ 12.5%',
              icon: Icons.trending_up_rounded,
              background: const Color(0xFFE8F4EE),
              foreground: AppColors.emerald,
            ),
            _statCard(
              title: 'Total Expenses',
              amount: '₹10,150',
              change: '↓ 4.2%',
              icon: Icons.trending_down_rounded,
              background: const Color(0xFFFFF0EF),
              foreground: AppColors.expense,
            ),
            _statCard(
              title: 'Savings',
              amount: '₹24,850',
              change: '71% of income',
              icon: Icons.savings_rounded,
              background: const Color(0xFFF1EEE2),
              foreground: const Color(0xFF9A762E),
            ),
          ],
        );
      },
    );
  }

  Widget _statCard({
    required String title,
    required String amount,
    required String change,
    required IconData icon,
    required Color background,
    required Color foreground,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border.withValues(alpha: .7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foreground.withValues(alpha: .78),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Container(
                width: 31,
                height: 31,
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: .72),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: foreground, size: 16),
              ),
            ],
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amount,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            change,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: foreground.withValues(alpha: .80),
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // SPENDING + BUDGET
  // ================================================================

  Widget _buildMainAnalytics(bool isDesktop) {
    if (!isDesktop) {
      return Column(
        children: [
          _spendingCard(),
          const SizedBox(height: 14),
          _budgetCard(),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _spendingCard()),
        const SizedBox(width: 12),
        Expanded(child: _budgetCard()),
      ],
    );
  }

  // ================================================================
  // SPENDING
  // ================================================================

  Widget _spendingCard() {
    return _largeCard(
      title: 'Spending Overview',
      subtitle: 'Your activity this week',
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFE7F2EC),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Text(
          'This week',
          style: TextStyle(
            color: AppColors.emerald,
            fontSize: 8,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _bar('Mon', 42, AppColors.blue),
                _bar('Tue', 32, AppColors.emerald),
                _bar('Wed', 70, AppColors.purple),
                _bar('Thu', 48, AppColors.gold),
                _bar('Fri', 86, AppColors.coral, active: true),
                _bar('Sat', 58, AppColors.blue),
                _bar('Sun', 37, AppColors.emerald),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF4EF),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.mint,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.insights_rounded,
                    color: AppColors.emerald,
                    size: 14,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Weekly spending',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Text(
                  '₹4,850',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // BUDGET
  // ================================================================

  Widget _budgetCard() {
    return _largeCard(
      title: 'Monthly Budget',
      subtitle: '₹30,000 monthly limit',
      child: Column(
        children: [
          const SizedBox(height: 2),
          SizedBox(
            width: 128,
            height: 128,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 116,
                  height: 116,
                  child: CircularProgressIndicator(
                    value: 0.66,
                    strokeWidth: 10,
                    backgroundColor: AppColors.softGrey,
                    valueColor: const AlwaysStoppedAnimation(AppColors.emerald),
                  ),
                ),
                Container(
                  width: 82,
                  height: 82,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEAF5EF),
                    shape: BoxShape.circle,
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '66%',
                        style: TextStyle(
                          color: AppColors.emerald,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'used',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            '₹10,150 spent',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            '₹19,850 remaining',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 9),
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              Expanded(
                child: _miniBudgetInfo('Spent', '₹10,150', AppColors.expense),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: _miniBudgetInfo(
                  'Remaining',
                  '₹19,850',
                  AppColors.emerald,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniBudgetInfo(String title, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F7F3),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 8),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              amount,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // CATEGORY + SAVINGS
  // ================================================================

  Widget _buildCategoryAndSavings(bool isDesktop) {
    if (!isDesktop) {
      return Column(
        children: [
          _categoryCard(),
          const SizedBox(height: 14),
          _savingsCard(),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _categoryCard()),
        const SizedBox(width: 12),
        Expanded(child: _savingsCard()),
      ],
    );
  }

  Widget _categoryCard() {
    return _largeCard(
      title: 'Top Spending Category',
      subtitle: 'Where your money goes',
      child: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEBDD),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.restaurant_rounded,
                  color: AppColors.coral,
                  size: 22,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Food & Dining',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      '₹4,250',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '42%',
                  style: TextStyle(
                    color: AppColors.coral,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.42,
              minHeight: 6,
              backgroundColor: AppColors.softGrey,
              valueColor: AlwaysStoppedAnimation(AppColors.coral),
            ),
          ),
          const SizedBox(height: 7),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Monthly expenses',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 9),
              ),
              Text(
                '42% of total',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================================================================
  // SAVINGS
  // ================================================================

  Widget _savingsCard() {
    return _largeCard(
      title: 'Savings Goal',
      subtitle: 'Keep moving towards your goal',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 9),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.emerald,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.laptop_mac_rounded,
                  color: AppColors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'New Laptop',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Target ₹60,000',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              const Text(
                '58%',
                style: TextStyle(
                  color: AppColors.emerald,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '₹35,000 saved',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '₹25,000 left',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 9),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.58,
              minHeight: 7,
              backgroundColor: AppColors.softGrey,
              valueColor: AlwaysStoppedAnimation(AppColors.emerald),
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'You are doing great! ✨',
            style: TextStyle(
              color: AppColors.emerald,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // TRANSACTIONS + INSIGHT
  // ================================================================

  Widget _buildTransactionsAndInsight(bool isDesktop) {
    if (!isDesktop) {
      return Column(
        children: [
          _transactionsCard(),
          const SizedBox(height: 14),
          _insightCard(),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _transactionsCard()),
        const SizedBox(width: 12),
        Expanded(child: _insightCard()),
      ],
    );
  }

  Widget _transactionsCard() {
    return _largeCard(
      title: 'Recent Transactions',
      subtitle: 'Your latest activity',
      trailing: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TransactionListScreen()),
          );
        },
        child: const Text(
          'View all',
          style: TextStyle(
            color: AppColors.emerald,
            fontWeight: FontWeight.w700,
            fontSize: 10,
          ),
        ),
      ),
      child: Column(
        children: [
          _transaction(
            Icons.restaurant_rounded,
            'Food',
            'Today',
            '-₹350',
            AppColors.coral,
          ),
          _transaction(
            Icons.shopping_bag_rounded,
            'Shopping',
            'Yesterday',
            '-₹1,200',
            AppColors.purple,
          ),
          _transaction(
            Icons.work_rounded,
            'Salary',
            '8 Sep',
            '+₹30,000',
            AppColors.emerald,
          ),
          _transaction(
            Icons.directions_bus_rounded,
            'Transport',
            '7 Sep',
            '-₹180',
            AppColors.blue,
          ),
        ],
      ),
    );
  }

  // ================================================================
  // INSIGHT
  // ================================================================

  Widget _insightCard() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryLight, AppColors.emerald],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: .08),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.gold,
              size: 20,
            ),
          ),
          const SizedBox(height: 11),
          const Text(
            'Money Insight',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'You spent 18% less on food this month. That means your spending habits are moving in the right direction.',
            style: TextStyle(
              color: Color(0xFFE0EFE8),
              fontSize: 10,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 11),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .09),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.trending_down_rounded,
                  color: Color(0xFF9BE0BC),
                  size: 16,
                ),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Keep it up! Your budget is on track.',
                    style: TextStyle(
                      color: Color(0xFFC7E8D6),
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // COMMON CARD
  // ================================================================

  Widget _largeCard({
    required String title,
    required String subtitle,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: .02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 7),
                trailing,
              ],
            ],
          ),
          child,
        ],
      ),
    );
  }

  // ================================================================
  // BAR
  // ================================================================

  Widget _bar(String day, double height, Color color, {bool active = false}) {
    return Flexible(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: active ? 21 : 18,
            height: height,
            decoration: BoxDecoration(
              color: active ? color : color.withValues(alpha: .38),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            day,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 8,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // TRANSACTION ROW
  // ================================================================

  Widget _transaction(
    IconData icon,
    String title,
    String date,
    String amount,
    Color iconColor,
  ) {
    final bool positive = amount.startsWith('+');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: const TextStyle(
                    color: AppColors.textLight,
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            amount,
            style: TextStyle(
              color: positive ? AppColors.emerald : AppColors.textPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
