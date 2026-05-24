import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class CategoryPieChart extends StatelessWidget {
  final Map<String, double> data; // category → amount

  const CategoryPieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final sections = data.entries.map((e) {
      final color = _colorFor(e.key);
      return PieChartSectionData(
        value: e.value,
        title: '${e.key}\n${e.value.toStringAsFixed(0)}',
        color: color,
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return PieChart(
      PieChartData(
        sections: sections,
        sectionsSpace: 2,
        centerSpaceRadius: 40,
        pieTouchData: PieTouchData(enabled: true),
      ),
      swapAnimationDuration: const Duration(milliseconds: 500),
      swapAnimationCurve: Curves.easeInOut,
    );
  }

  static Color _colorFor(String category) {
    switch (category.toLowerCase()) {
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
