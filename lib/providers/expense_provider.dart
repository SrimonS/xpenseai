// ExpenseProvider is the "brain" of the app.
// It holds all expense data and tells the UI when something changes.
// Any screen that needs expense data just "listens" to this provider.

import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../database/database_helper.dart';

class ExpenseProvider extends ChangeNotifier {
  // The list of all expenses (kept in memory for fast access)
  List<Expense> _expenses = [];

  // Getter so screens can read the list (but not modify it directly)
  List<Expense> get expenses => _expenses;

  // Total amount spent across all expenses
  double get totalExpenses {
    return _expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  // Expenses grouped by category with their totals
  Map<String, double> get totalByCategory {
    final Map<String, double> totals = {};
    for (final expense in _expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  // Expenses from the current month only
  List<Expense> get thisMonthExpenses {
    final now = DateTime.now();
    return _expenses.where((e) {
      return e.date.year == now.year && e.date.month == now.month;
    }).toList();
  }

  // Total spent this month
  double get thisMonthTotal {
    return thisMonthExpenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  // Called when the app starts — loads all expenses from the database
  Future<void> loadExpenses() async {
    _expenses = await DatabaseHelper.instance.getAllExpenses();
    notifyListeners(); // tells all listening screens to rebuild
  }

  // Add a new expense
  Future<void> addExpense(Expense expense) async {
    await DatabaseHelper.instance.insertExpense(expense);
    await loadExpenses(); // refresh the list
  }

  // Update an existing expense
  Future<void> updateExpense(Expense expense) async {
    await DatabaseHelper.instance.updateExpense(expense);
    await loadExpenses();
  }

  // Delete an expense by ID
  Future<void> deleteExpense(int id) async {
    await DatabaseHelper.instance.deleteExpense(id);
    await loadExpenses();
  }

  // Build a plain-text summary of expenses to give context to the AI
  String buildExpenseSummary() {
    if (_expenses.isEmpty) return 'No expenses recorded yet.';

    final buffer = StringBuffer();
    buffer.writeln('Total spent: ₹${totalExpenses.toStringAsFixed(2)}');
    buffer.writeln('This month: ₹${thisMonthTotal.toStringAsFixed(2)}');
    buffer.writeln('');
    buffer.writeln('Spending by category:');
    totalByCategory.forEach((category, amount) {
      buffer.writeln('  - $category: ₹${amount.toStringAsFixed(2)}');
    });
    buffer.writeln('');
    buffer.writeln('Recent expenses (last 5):');
    final recent = _expenses.take(5);
    for (final e in recent) {
      buffer.writeln('  - ${e.title} (${e.category}): ₹${e.amount.toStringAsFixed(2)}');
    }
    return buffer.toString();
  }
}
