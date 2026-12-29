import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  static const Color budgetBackground = Color(0xFFF3F8F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: budgetBackground,

      appBar: AppBar(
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
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            // ========================================================
            // PAGE TITLE - CENTERED
            // ========================================================

            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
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

            // ========================================================
            // MONTHLY BUDGET
            // ========================================================
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: _buildBudgetOverview(),
              ),
            ),

            const SizedBox(height: 14),

            // ========================================================
            // CATEGORY TITLE
            // ========================================================
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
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
                      onPressed: () {},
                      icon: const Icon(Icons.add_rounded, size: 16),
                      label: const Text(
                        'Add',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.emerald,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 2),

            // ========================================================
            // CATEGORY CARDS
            // ========================================================
            _budgetCard(
              title: 'Food',
              spent: '₹4,250',
              limit: '₹6,000',
              progress: 0.72,
              icon: Icons.restaurant_rounded,
              color: AppColors.food,
              background: const Color(0xFFFFF0E6),
            ),

            _budgetCard(
              title: 'Shopping',
              spent: '₹2,500',
              limit: '₹5,200',
              progress: 0.48,
              icon: Icons.shopping_bag_outlined,
              color: AppColors.purple,
              background: const Color(0xFFF0EDFF),
            ),

            _budgetCard(
              title: 'Transport',
              spent: '₹1,200',
              limit: '₹3,400',
              progress: 0.35,
              icon: Icons.directions_car_outlined,
              color: AppColors.blue,
              background: const Color(0xFFEAF4FC),
            ),

            _budgetCard(
              title: 'Entertainment',
              spent: '₹900',
              limit: '₹3,000',
              progress: 0.30,
              icon: Icons.movie_outlined,
              color: AppColors.entertainment,
              background: const Color(0xFFF9EDF4),
            ),

            _budgetCard(
              title: 'Health',
              spent: '₹750',
              limit: '₹2,500',
              progress: 0.30,
              icon: Icons.favorite_border_rounded,
              color: AppColors.health,
              background: const Color(0xFFE9F6F0),
            ),

            const SizedBox(height: 2),

            // ========================================================
            // SMART TIP
            // ========================================================
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: _buildTipCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // MONTHLY OVERVIEW
  // ================================================================

  Widget _buildBudgetOverview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.emerald, Color(0xFF3C9472)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.emerald.withValues(alpha: .12),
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
                  'Monthly Budget',
                  style: TextStyle(
                    color: Color(0xDFFFFFFF),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .13),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'September 2026',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          const Text(
            '₹30,000',
            style: TextStyle(
              color: Colors.white,
              fontSize: 29,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 2),

          const Text(
            'Total monthly spending limit',
            style: TextStyle(color: Color(0xBFFFFFFF), fontSize: 10),
          ),

          const SizedBox(height: 18),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.34,
              minHeight: 8,
              backgroundColor: Color(0x35FFFFFF),
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.gold),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Color(0xCCFFFFFF),
                      size: 15,
                    ),
                    SizedBox(width: 5),
                    Text(
                      '₹10,150 spent',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const Text(
                '₹19,850 left',
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================================================================
  // CATEGORY BUDGET
  // ================================================================

  Widget _budgetCard({
    required String title,
    required String spent,
    required String limit,
    required double progress,
    required IconData icon,
    required Color color,
    required Color background,
  }) {
    final percentage = (progress * 100).round();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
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
                color: AppColors.primary.withValues(alpha: .018),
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
                    child: Icon(icon, color: color, size: 19),
                  ),

                  const SizedBox(width: 11),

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

                        const SizedBox(height: 3),

                        Text(
                          '$spent of $limit',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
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
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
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
                    '${100 - percentage}% left',
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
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

  // ================================================================
  // SMART TIP
  // ================================================================

  Widget _buildTipCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F4EE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.emerald.withValues(alpha: .10)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lightbulb_outline_rounded,
              color: AppColors.gold,
              size: 19,
            ),
          ),

          const SizedBox(width: 11),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart Budget Tip',
                  style: TextStyle(
                    color: AppColors.emerald,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'You are within your monthly budget. Keep tracking your daily expenses.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 9,
                    height: 1.4,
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
