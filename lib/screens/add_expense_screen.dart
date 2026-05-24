import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spendly/providers/expense_provider.dart';
import 'package:spendly/widgets/expense_form.dart';

class AddExpenseScreen extends StatelessWidget {
  const AddExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Expense'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: provider.toggleTheme,
            tooltip: 'Toggle Dark/Light',
          ),
        ],
      ),
      body: const Padding(padding: EdgeInsets.all(16.0), child: ExpenseForm()),
    );
  }
}
