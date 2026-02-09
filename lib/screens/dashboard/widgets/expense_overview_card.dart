import 'package:flutter/material.dart';

class ExpenseOverviewCard extends StatelessWidget {
  final int expenseCount;
  final double totalSpent;
  final VoidCallback onTap;

  const ExpenseOverviewCard({
    super.key,
    required this.expenseCount,
    required this.totalSpent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            const Icon(Icons.receipt_long,
                size: 32, color: Colors.orange),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Expenses',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('$expenseCount entries'),
                Text(
                  '₹${totalSpent.toStringAsFixed(0)} spent',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}