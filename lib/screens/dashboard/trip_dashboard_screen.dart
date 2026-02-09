import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_expense_app/screens/dashboard/widgets/expense_overview_card.dart';

import '../../models/trip_model.dart';
import '../../providers/expense_provider.dart';
import '../../providers/member_provider.dart';

import '../members/members_screen.dart';
import '../expenses/expenses_list_screen.dart';
import '../../features/settlement/settlement_screen.dart';

import 'widgets/trip_header_card.dart';
import 'widgets/members_overview_card.dart';
import 'widgets/expense_pie_chart.dart';
import 'widgets/member_contribution_chart.dart';

class TripDashboardScreen extends ConsumerWidget {
  final Trip trip;

  const TripDashboardScreen({super.key, required this.trip});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expenseProvider(trip.id!));
    final members = ref.watch(memberProvider(trip.id!));

    final totalSpent =
        expenses.fold<double>(0, (sum, e) => sum + e.amount);

    final memberMap = {
      for (final m in members) m.id!: m,
    };

    return Scaffold(
      appBar: AppBar(title: Text(trip.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🔹 Trip Header (Budget / Spent / Remaining)
            TripHeaderCard(
              budget: trip.budget,
              spent: totalSpent,
            ),

            const SizedBox(height: 20),

            /// 🔹 Members
            MembersOverviewCard(
              memberCount: members.length,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MembersScreen(tripId: trip.id!),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            /// 🔹 Expenses
            ExpenseOverviewCard(
              expenseCount: expenses.length,
              totalSpent: totalSpent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ExpenseListScreen(tripId: trip.id!),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            /// 🔹 Charts
            if (expenses.isNotEmpty) ...[
              ExpensePieChart(expenses: expenses),
              const SizedBox(height: 24),
              MemberContributionChart(
                expenses: expenses,
                memberMap: memberMap,
              ),
              const SizedBox(height: 24),
            ],

            /// 🔹 Settlement
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.balance),
                label: const Text('Settle Expenses'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          SettlementScreen(tripId: trip.id!),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}