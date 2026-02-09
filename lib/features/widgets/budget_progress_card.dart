import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/expense_provider.dart';

class BudgetProgressCard extends ConsumerWidget {
  final int tripId;
  final double budget; // pass budget later

  const BudgetProgressCard({
    super.key,
    required this.tripId,
    this.budget = 50000, // TEMP default
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expenseProvider(tripId));
    final spent =
        expenses.fold<double>(0, (s, e) => s + e.amount);

    final double progress = (spent / budget).clamp(0, 1);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Budget Usage',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 8),
            Text(
              '₹${spent.toStringAsFixed(0)} / ₹${budget.toStringAsFixed(0)}',
            ),
          ],
        ),
      ),
    );
  }
}