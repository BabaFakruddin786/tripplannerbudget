import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_expense_app/screens/dashboard/widgets/empty_trips_view.dart';
import 'package:travel_expense_app/screens/trips/add_trip_screen.dart';

import '../../providers/trip_provider.dart';
import 'trip_dashboard_screen.dart';
import 'widgets/trip_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trips'),
        elevation: 0,
      ),

      body: trips.isEmpty
          ? EmptyTripsView(
              onCreateTrip: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddTripScreen(),
                  ),
                );
              },
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: trips.length,
              itemBuilder: (_, i) {
                final trip = trips[i];
                return TripCard(
                  trip: trip,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TripDashboardScreen(trip: trip),
                      ),
                    );
                  },
                );
              },
            ),

      /// FAB appears only when trips exist
      floatingActionButton: trips.isNotEmpty
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddTripScreen(),
                  ),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}