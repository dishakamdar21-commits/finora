
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/transaction_model.dart';
import '../models/budget_model.dart';
import '../utils/app_constants.dart';

class TransactionService {
  static const String _transactionsKey = 'finora_transactions';
  static const String _budgetKey = 'finora_monthly_budget';
  static const String _categoryBudgetsKey = 'finora_category_budgets';

  // Save all transactions
  Future<void> saveTransactions(List<TransactionModel> transactions) async {
    final prefs = await SharedPreferences.getInstance();

    final transactionList = transactions
        .map((transaction) => transaction.toMap())
        .toList();

    await prefs.setString(_transactionsKey, jsonEncode(transactionList));
  }

  // Get all saved transactions
  Future<List<TransactionModel>> getTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_transactionsKey);

    if (data == null || data.isEmpty) return [];

    final List<dynamic> decodedData = jsonDecode(data);

    return decodedData
        .map((item) => TransactionModel.fromMap(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }

  // Add transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    final transactions = await getTransactions();
    transactions.insert(0, transaction);
    await saveTransactions(transactions);
  }

  // Update transaction
  Future<void> updateTransaction(TransactionModel updatedTransaction) async {
    final transactions = await getTransactions();

    final index = transactions.indexWhere(
      (transaction) => transaction.id == updatedTransaction.id,
    );

    if (index != -1) {
      transactions[index] = updatedTransaction;
      await saveTransactions(transactions);
    }
  }

  // Delete transaction
  Future<void> deleteTransaction(String id) async {
    final transactions = await getTransactions();
    transactions.removeWhere((transaction) => transaction.id == id);
    await saveTransactions(transactions);
  }

  // Calculate income
  double calculateIncome(List<TransactionModel> transactions) {
    return transactions
        .where((transaction) => transaction.type == AppConstants.income)
        .fold(0.0, (total, transaction) => total + transaction.amount);
  }

  // Calculate expense
  double calculateExpense(List<TransactionModel> transactions) {
    return transactions
        .where((transaction) => transaction.type == AppConstants.expense)
        .fold(0.0, (total, transaction) => total + transaction.amount);
  }

  // Calculate balance
  double calculateBalance(List<TransactionModel> transactions) {
    return calculateIncome(transactions) - calculateExpense(transactions);
  }

  // Save monthly budget
  Future<void> saveBudget(double budget) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_budgetKey, budget);
  }

  // Get monthly budget
  Future<double> getBudget() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_budgetKey) ??
        AppConstants.defaultMonthlyBudget;
  }

  // Save all category budgets
  Future<void> saveCategoryBudgets(List<BudgetModel> budgets) async {
    final prefs = await SharedPreferences.getInstance();

    final budgetList = budgets.map((budget) => budget.toMap()).toList();

    await prefs.setString(
      _categoryBudgetsKey,
      jsonEncode(budgetList),
    );
  }

  // Get category budgets
  Future<List<BudgetModel>> getCategoryBudgets() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_categoryBudgetsKey);

    if (data == null || data.isEmpty) return [];

    final List<dynamic> decodedData = jsonDecode(data);

    return decodedData
        .map((item) => BudgetModel.fromMap(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }

  // Add category budget
  Future<void> addCategoryBudget(BudgetModel budget) async {
    final budgets = await getCategoryBudgets();

    final exists = budgets.any(
      (item) => item.category == budget.category,
    );

    if (exists) {
      throw Exception('Budget already exists for this category.');
    }

    budgets.add(budget);
    await saveCategoryBudgets(budgets);
  }

  // Update category budget
  Future<void> updateCategoryBudget(BudgetModel updatedBudget) async {
    final budgets = await getCategoryBudgets();

    final index = budgets.indexWhere(
      (item) => item.id == updatedBudget.id,
    );

    if (index != -1) {
      budgets[index] = updatedBudget;
      await saveCategoryBudgets(budgets);
    }
  }

  // Delete category budget
  Future<void> deleteCategoryBudget(String id) async {
    final budgets = await getCategoryBudgets();

    budgets.removeWhere((item) => item.id == id);

    await saveCategoryBudgets(budgets);
  }
}
