import 'package:flutter/material.dart';

class TripSummaryCard extends StatelessWidget {
  final double budget;
  final double spent;

  const TripSummaryCard({
    super.key,
    required this.budget,
    required this.spent,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = budget - spent;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Colors.indigo.shade400, Colors.indigo.shade700],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trip Summary',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Text(
            'Budget: ₹${budget.toStringAsFixed(0)}',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          Text(
            'Spent: ₹${spent.toStringAsFixed(0)}',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            remaining >= 0
                ? 'Remaining: ₹${remaining.toStringAsFixed(0)}'
                : 'Exceeded: ₹${remaining.abs().toStringAsFixed(0)}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}