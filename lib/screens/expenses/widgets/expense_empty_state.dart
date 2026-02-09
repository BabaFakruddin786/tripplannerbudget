import 'package:flutter/material.dart';

class ExpenseEmptyState extends StatelessWidget {
  const ExpenseEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.receipt_long, size: 72, color: Colors.grey),
          SizedBox(height: 12),
          Text('No expenses yet', style: TextStyle(fontSize: 16)),
          SizedBox(height: 6),
          Text('Tap + to add your first expense'),
        ],
      ),
    );
  }
}