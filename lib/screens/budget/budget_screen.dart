
import 'package:material_ui/material_ui.dart';

import '../../models/budget_model.dart';
import '../../models/transaction_model.dart';
import '../../services/transaction_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import 'budget_form_dialog.dart';
import '../../widgets/app_drawer.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final TransactionService _service = TransactionService();

  List<BudgetModel> _budgets = [];
  List<TransactionModel> _transactions = [];

  bool _loading = true;

  static const Color budgetBackground = Color(0xFFF3F8F5);

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final budgets = await _service.getCategoryBudgets();
    final transactions = await _service.getTransactions();

    if (!mounted) return;

    setState(() {
      _budgets = budgets;
      _transactions = transactions;
      _loading = false;
    });
  }

  double _spentForCategory(String category) {
    final now = DateTime.now();

    return _transactions
        .where((transaction) {
          return transaction.type == AppConstants.expense &&
              transaction.category.toLowerCase() ==
                  category.toLowerCase() &&
              transaction.date.year == now.year &&
              transaction.date.month == now.month;
        })
        .fold(0.0, (total, transaction) => total + transaction.amount);
  }

  double get _totalLimit {
    return _budgets.fold(0.0, (total, item) => total + item.limit);
  }

  double get _totalSpent {
    return _budgets.fold(
      0.0,
      (total, item) => total + _spentForCategory(item.category),
    );
  }

  String _money(double amount) {
    return '₹${amount.toStringAsFixed(0)}';
  }

  String get _monthName {
    const months = [
      'January', 'February', 'March', 'April',
      'May', 'June', 'July', 'August',
      'September', 'October', 'November', 'December',
    ];

    final now = DateTime.now();
    return '${months[now.month - 1]} ${now.year}';
  }

  Color _categoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return AppColors.food;
      case 'transport':
        return AppColors.transport;
      case 'shopping':
        return AppColors.shopping;
      case 'bills':
        return AppColors.bills;
      case 'entertainment':
        return AppColors.entertainment;
      case 'health':
        return AppColors.health;
      case 'education':
        return AppColors.education;
      default:
        return AppColors.other;
    }
  }

  Color _categoryBackground(String category) {
    return _categoryColor(category).withValues(alpha: 0.13);
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant_rounded;
      case 'transport':
        return Icons.directions_car_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'bills':
        return Icons.receipt_long_rounded;
      case 'entertainment':
        return Icons.movie_rounded;
      case 'health':
        return Icons.favorite_rounded;
      case 'education':
        return Icons.school_rounded;
      default:
        return Icons.category_rounded;
    }
  }

    Future<void> _showBudgetDialog({BudgetModel? existing}) async {
    final result = await showDialog<BudgetModel>(
      context: context,
      builder: (dialogContext) {
        return BudgetFormDialog(existing: existing);
      },
    );

    if (result == null || !mounted) return;

    try {
      if (existing == null) {
        await _service.addCategoryBudget(result);
      } else {
        await _service.updateCategoryBudget(result);
      }

      await _loadData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            existing == null
                ? 'Budget added successfully'
                : 'Budget updated successfully',
          ),
          backgroundColor: AppColors.emerald,
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst('Exception: ', ''),
          ),
          backgroundColor: AppColors.expense,
        ),
      );
    }
  }

  Future<void> _deleteBudget(BudgetModel budget) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Budget?'),
        content: Text(
          'Do you want to delete the ${budget.category} budget?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.expense),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await _service.deleteCategoryBudget(budget.id);
    await _loadData();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Budget deleted successfully'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: budgetBackground,
      drawer: const AppDrawer(selectedIndex: 2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
leading: Builder(
  builder: (context) => IconButton(
    icon: const Icon(Icons.menu_rounded),
    onPressed: () => Scaffold.of(context).openDrawer(),
  ),
),
        backgroundColor: budgetBackground,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.calendar_month_outlined,
              color: AppColors.emerald,
              size: 19,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppColors.emerald,
                ),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: double.infinity),
                      child: const Column(
                        children: [
                          Text(
                            'Budget',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Plan your spending with confidence',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),

                  _buildOverview(),

                  const SizedBox(height: 14),

                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: double.infinity),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Category Budgets',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => _showBudgetDialog(),
                            icon: const Icon(Icons.add_rounded, size: 17),
                            label: const Text(
                              'Add',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.emerald,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (_budgets.isEmpty)
                    _buildEmptyState()
                  else
                    ..._budgets.map(_buildBudgetCard),

                  const SizedBox(height: 12),
                  _buildTipCard(),
                ],
              ),
      ),
    );
  }

  Widget _buildOverview() {
    final remaining = (_totalLimit - _totalSpent).clamp(
      0.0,
      double.infinity,
    );

    final progress = _totalLimit <= 0
        ? 0.0
        : (_totalSpent / _totalLimit).clamp(0.0, 1.0);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: double.infinity),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.emerald,
                Color(0xFF3C9472),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.emerald.withValues(alpha: 0.12),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Monthly Category Budget',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    _monthName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _money(_totalLimit),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 29,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                'Total category spending limit',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation(
                    AppColors.gold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${_money(_totalSpent)} spent',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '${_money(remaining)} left',
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.account_balance_wallet_outlined,
              size: 38,
              color: AppColors.emerald,
            ),
            const SizedBox(height: 10),
            const Text(
              'No category budgets yet',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Create your first budget to track category spending.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _showBudgetDialog(),
              icon: const Icon(Icons.add),
              label: const Text('Create Budget'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.emerald,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetCard(BudgetModel budget) {
    final spent = _spentForCategory(budget.category);
    final progress = budget.limit <= 0
        ? 0.0
        : (spent / budget.limit).clamp(0.0, 1.0);

    final percentage = budget.limit <= 0
        ? 0
        : (spent / budget.limit * 100).round();

    final color = _categoryColor(budget.category);
    final background = _categoryBackground(budget.category);
    final remaining = (budget.limit - spent).clamp(
      0.0,
      double.infinity,
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: double.infinity),
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.018),
                blurRadius: 9,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: background,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      _categoryIcon(budget.category),
                      color: color,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          budget.category,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${_money(spent)} of ${_money(budget.limit)}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: background,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$percentage%',
                      style: TextStyle(
                        color: color,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(
                      Icons.more_vert,
                      color: AppColors.textSecondary,
                      size: 19,
                    ),
                    onSelected: (value) {
                      if (value == 'edit') {
                        _showBudgetDialog(existing: budget);
                      } else if (value == 'delete') {
                        _deleteBudget(budget);
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit'),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 11),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: AppColors.softGrey,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${_money(remaining)} left',
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              if (spent > budget.limit)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Budget limit exceeded',
                      style: TextStyle(
                        color: AppColors.expense,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTipCard() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: double.infinity),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F4EE),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.emerald.withValues(alpha: 0.10),
            ),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                color: AppColors.gold,
                size: 25,
              ),
              SizedBox(width: 11),
              Expanded(
                child: Text(
                  'Your budget progress updates automatically '
                  'when you add expenses in the same category.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
