import 'package:flutter/material.dart';
import 'package:travel_expense_app/screens/expenses/expenses_list_screen.dart';
import '../../models/trip_model.dart';
import '../members/members_screen.dart';

class TripHomeScreen extends StatelessWidget {
  final Trip trip;
  const TripHomeScreen({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(trip.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TripInfoCard(trip: trip),
            const SizedBox(height: 24),
            _TripAction(
              title: 'Members',
              subtitle: 'Who are going?',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MembersScreen(tripId: trip.id!),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            _TripAction(
              title: 'Expenses',
              subtitle: 'Coming next step',
               onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExpenseListScreen(tripId: trip.id!),
                  ),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}

class _TripInfoCard extends StatelessWidget {
  final Trip trip;
  const _TripInfoCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Budget', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(
            '₹${trip.budget.toStringAsFixed(0)}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _TripAction extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _TripAction({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
