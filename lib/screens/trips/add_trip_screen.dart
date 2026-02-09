import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/trip_model.dart';
import '../../providers/trip_provider.dart';

class AddTripScreen extends ConsumerStatefulWidget {
  const AddTripScreen({super.key});

  @override
  ConsumerState<AddTripScreen> createState() => _AddTripScreenState();
}

class _AddTripScreenState extends ConsumerState<AddTripScreen> {
  final _nameCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();

  DateTime start = DateTime.now();
  DateTime end = DateTime.now().add(const Duration(days: 1));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Trip')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Trip Name'),
            ),
            TextField(
              controller: _budgetCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Budget'),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                final trip = Trip(
                  name: _nameCtrl.text,
                  startDate: start,
                  endDate: end,
                  budget: double.parse(_budgetCtrl.text),
                );

                await ref.read(tripProvider.notifier).addTrip(trip);
                Navigator.pop(context);
              },
              child: const Text('Create Trip'),
            )
          ],
        ),
      ),
    );
  }
}