import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/expense_provider.dart';
import '../../providers/member_provider.dart';

class MemberContributionChart extends ConsumerWidget {
  final int tripId;

  const MemberContributionChart({super.key, required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expenseProvider(tripId));
    final members = ref.watch(memberProvider(tripId));

    if (expenses.isEmpty || members.isEmpty) {
      return const Text('No contribution data');
    }

    final Map<int, double> contribution = {
      for (final m in members) m.id!: 0,
    };

    for (final e in expenses) {
      contribution[e.paidByMemberId] =
          (contribution[e.paidByMemberId] ?? 0) + e.amount;
    }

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
              'Member Contribution',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  barGroups: contribution.entries.map((e) {
                    final memberName = members
                        .firstWhere((m) => m.id == e.key)
                        .name;
                    return BarChartGroupData(
                      x: e.key,
                      barRods: [
                        BarChartRodData(
                          toY: e.value,
                          width: 14,
                        ),
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles:
                        const AxisTitles(sideTitles: SideTitles(showTitles: true)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          final member = members
                              .firstWhere((m) => m.id == value.toInt());
                          return Text(
                            member.name,
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}