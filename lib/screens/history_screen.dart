import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spendly/models/expense.dart';
import 'package:spendly/providers/expense_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenses = Provider.of<ExpenseProvider>(context).allExpenses;

    if (expenses.isEmpty) {
      return const Center(child: Text('No expenses recorded yet.'));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Expense History')),
      body: ListView.separated(
        itemCount: expenses.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final Expense e = expenses[index];
          final date = DateFormat('yMMMd').format(e.date.toLocal());
          final amount = NumberFormat.currency(
            symbol: '\$',
          ).format(e.amount).toString();
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: _categoryColor(e.category),
              child: Text(
                e.category[0].toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(e.description),
            subtitle: Text('$date • ${e.category}'),
            trailing: Text(
              amount,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
    );
  }

  Color _categoryColor(String cat) {
    switch (cat) {
      case 'food':
        return Colors.pink;
      case 'entertainment':
        return Colors.deepOrange;
      case 'transport':
        return Colors.green;
      case 'rent':
        return Colors.blue;
      case 'health':
        return Colors.purple;
      case 'misc':
      default:
        return Colors.grey;
    }
  }
}
