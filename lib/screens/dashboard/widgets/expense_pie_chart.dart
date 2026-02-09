import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../models/expense_model.dart';

class ExpensePieChart extends StatelessWidget {
  final List<Expense> expenses;

  const ExpensePieChart({super.key, required this.expenses});

  static const _colors = [
    Color(0xFFB5EAEA),
    Color(0xFFFFDAC1),
    Color(0xFFC7CEEA),
    Color(0xFFFFB7B2),
    Color(0xFFE2F0CB),
    Color(0xFFF3D1F4),
  ];

  @override
  Widget build(BuildContext context) {
    final Map<String, double> totals = {};

    for (final e in expenses) {
      totals[e.title] = (totals[e.title] ?? 0) + e.amount;
    }

    final entries = totals.entries.toList();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Expense Breakdown',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 220,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 60, // donut
                  sectionsSpace: 4,
                  sections: List.generate(entries.length, (i) {
                    return PieChartSectionData(
                      value: entries[i].value,
                      color: _colors[i % _colors.length],
                      radius: 50,
                      showTitle: false,
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔹 Legend
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: List.generate(entries.length, (i) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: _colors[i % _colors.length],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      entries[i].key,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}