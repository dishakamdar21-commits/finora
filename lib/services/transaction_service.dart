import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/transaction_model.dart';
import '../utils/app_constants.dart';

class TransactionService {
  static const String _transactionsKey = 'finora_transactions';
  static const String _budgetKey = 'finora_monthly_budget';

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

    final String? data = prefs.getString(_transactionsKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(data);

    return decodedData
        .map(
          (item) => TransactionModel.fromMap(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  // Add a new transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    final transactions = await getTransactions();

    transactions.insert(0, transaction);

    await saveTransactions(transactions);
  }

  // Update an existing transaction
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

  // Delete a transaction
  Future<void> deleteTransaction(String id) async {
    final transactions = await getTransactions();

    transactions.removeWhere((transaction) => transaction.id == id);

    await saveTransactions(transactions);
  }

  // Calculate total income
  double calculateIncome(List<TransactionModel> transactions) {
    return transactions
        .where((transaction) => transaction.type == AppConstants.income)
        .fold(0.0, (total, transaction) => total + transaction.amount);
  }

  // Calculate total expense
  double calculateExpense(List<TransactionModel> transactions) {
    return transactions
        .where((transaction) => transaction.type == AppConstants.expense)
        .fold(0.0, (total, transaction) => total + transaction.amount);
  }

  // Calculate remaining balance
  double calculateBalance(List<TransactionModel> transactions) {
    final income = calculateIncome(transactions);
    final expense = calculateExpense(transactions);

    return income - expense;
  }

  // Save monthly budget
  Future<void> saveBudget(double budget) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setDouble(_budgetKey, budget);
  }

  // Get monthly budget
  Future<double> getBudget() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getDouble(_budgetKey) ?? AppConstants.defaultMonthlyBudget;
  }
}
