import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';

class BudgetProgress extends StatelessWidget {
  final double budget;
  final double expense;

  const BudgetProgress({
    super.key,
    required this.budget,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    final double remaining = budget - expense;

    final double progress = budget <= 0
        ? 0
        : (expense / budget).clamp(0.0, 1.0);

    final bool exceeded = expense > budget;

    final Color progressColor = exceeded
        ? AppColors.expense
        : AppColors.emerald;

    final int percentage = budget <= 0 ? 0 : ((expense / budget) * 100).round();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.035),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =========================
          // HEADER
          // =========================
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.mint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: AppColors.primary,
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Monthly Budget',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Track your spending limit',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Status
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: progressColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      exceeded
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_outline,
                      size: 14,
                      color: progressColor,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      exceeded ? 'Exceeded' : 'On track',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: progressColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // =========================
          // AMOUNT SECTION
          // =========================
          Row(
            children: [
              Expanded(
                child: _AmountInfo(
                  label: 'Spent',
                  amount: '₹${expense.toStringAsFixed(0)}',
                  color: AppColors.expense,
                ),
              ),
              Container(width: 1, height: 42, color: AppColors.divider),
              const SizedBox(width: 20),
              Expanded(
                child: _AmountInfo(
                  label: 'Budget',
                  amount: '₹${budget.toStringAsFixed(0)}',
                  color: AppColors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // =========================
          // PROGRESS HEADER
          // =========================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Budget usage',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: progressColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          // =========================
          // PROGRESS BAR
          // =========================
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: AppColors.lightGreen,
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),

          const SizedBox(height: 16),

          // =========================
          // REMAINING
          // =========================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
            decoration: BoxDecoration(
              color: exceeded
                  ? AppColors.expense.withValues(alpha: 0.07)
                  : AppColors.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  exceeded ? Icons.trending_up_rounded : Icons.savings_outlined,
                  size: 18,
                  color: progressColor,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    exceeded
                        ? 'You exceeded your budget by ₹${remaining.abs().toStringAsFixed(0)}'
                        : '₹${remaining.toStringAsFixed(0)} remaining this month',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: progressColor,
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
}

class _AmountInfo extends StatelessWidget {
  final String label;
  final String amount;
  final Color color;

  const _AmountInfo({
    required this.label,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 5),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            amount,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
