import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:spendly/models/expense.dart';
import 'package:spendly/utils/category_util.dart';

class ExpenseProvider extends ChangeNotifier {
  final Box<Expense> _box = Hive.box<Expense>('expenses');
  final Box<Expense> _archiveBox = Hive.box<Expense>('expenses_archive');

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  List<Expense> get allExpenses =>
      _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));

  /// Add a new expense, auto‑categorising it.
  Future<void> addExpense({
    required double amount,
    required String description,
  }) async {
    final category = CategoryUtil.autoCategory(description);
    final expense = Expense(
      amount: amount,
      description: description,
      category: category,
      date: DateTime.now().toUtc(),
    );
    await _box.add(expense);
    notifyListeners();
  }

  /// Monthly total for the *current* month (UTC)
  double get monthlyTotal {
    final now = DateTime.now().toUtc();
    return _box.values
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  /// Breakdown per category for the current month
  Map<String, double> get monthlyCategoryBreakdown {
    final now = DateTime.now().toUtc();
    final map = <String, double>{};
    for (final e in _box.values) {
      if (e.date.year == now.year && e.date.month == now.month) {
        map.update(e.category, (v) => v + e.amount, ifAbsent: () => e.amount);
      }
    }
    return map;
  }

  /// Called at app start – archives previous month data if we crossed a month.
  Future<void> handleMonthTransition() async {
    final now = DateTime.now().toUtc();

    // Find the latest expense month stored
    if (_box.isEmpty) return;
    final latest = _box.values
        .map((e) => DateTime(e.date.year, e.date.month))
        .reduce((a, b) => a.isAfter(b) ? a : b);

    // If the latest month is *before* the current month, archive it.
    if (latest.isBefore(DateTime(now.year, now.month))) {
      final toArchive = _box.values
          .where((e) => DateTime(e.date.year, e.date.month) == latest)
          .toList();

      for (final e in toArchive) {
        await _archiveBox.add(e);
        await e.delete(); // remove from main box
      }
      notifyListeners();
    }
  }

  // Theme toggle -----------------------------------------------------------
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
