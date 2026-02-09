import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/member_provider.dart';
import '../../providers/expense_provider.dart';
import 'settlement_engine.dart';

class SettlementScreen extends ConsumerWidget {
  final int tripId;

  const SettlementScreen({super.key, required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final members = ref.watch(memberProvider(tripId));
    final expenses = ref.watch(expenseProvider(tripId));

    final settlements = SettlementEngine.calculate(
      members: members,
      expenses: expenses,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Settlement')),
      body: settlements.isEmpty
          ? const Center(child: Text('All settled 🎉'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: settlements.length,
              itemBuilder: (_, i) {
                final s = settlements[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: Colors.white,
                  ),
                  child: Text(
                    '${s.from} pays ${s.to} ₹${s.amount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
    );
  }
}