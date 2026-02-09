// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:travel_expense_app/features/widgets/budget_progress_card.dart';
// import 'package:travel_expense_app/features/widgets/member_contribution_chart.dart';
// import 'package:travel_expense_app/features/widgets/trip_summary_card.dart';

// import '../../models/trip_model.dart';
// import '../../providers/expense_provider.dart';
// import '../../providers/member_provider.dart';


// class DashboardScreen extends ConsumerWidget {
//   final Trip trip;

//   const DashboardScreen({super.key, required this.trip});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//    final expenses = ref.watch(expenseProvider(trip.id!));
//     final members = ref.watch(memberProvider(trip.id!));

//     final totalSpent =
//         expenses.fold(0.0, (sum, e) => sum + e.amount);

//     return Scaffold(
//       appBar: AppBar(title: Text(trip.name)),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TripSummaryCard(
//               totalMembers: members.length,
//               totalExpenses: totalSpent,
//             ),

//             const SizedBox(height: 16),

//             BudgetProgressCard(
//               budget: trip.budget,
//               spent: totalSpent,
//             ),

//             const SizedBox(height: 16),

//             MemberContributionChart(
//               expenses: expenses,
//               members: members,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }