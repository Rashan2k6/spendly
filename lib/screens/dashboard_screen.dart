import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spendly/providers/expense_provider.dart';
import 'package:spendly/widgets/category_pie_chart.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);
    final total = provider.monthlyTotal;
    final breakdown = provider.monthlyCategoryBreakdown;
    final formattedTotal = NumberFormat.currency(symbol: '\$').format(total);
    final monthName = DateFormat(
      'MMMM yyyy',
    ).format(DateTime.now()); // e.g., "May 2026"

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh month transition',
            onPressed: provider.handleMonthTransition,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Spending for $monthName',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Total: $formattedTotal',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Divider(height: 32),
            Expanded(child: CategoryPieChart(data: breakdown)),
          ],
        ),
      ),
    );
  }
}
