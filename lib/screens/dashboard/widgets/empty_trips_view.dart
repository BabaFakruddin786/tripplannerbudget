import 'package:flutter/material.dart';

class EmptyTripsView extends StatelessWidget {
  final VoidCallback onCreateTrip;

  const EmptyTripsView({
    super.key,
    required this.onCreateTrip,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// ICON / ILLUSTRATION
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.flight_takeoff_rounded,
                size: 60,
                color: Colors.blue.shade400,
              ),
            ),

            const SizedBox(height: 24),

            /// TITLE
            const Text(
              "No trips yet",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            /// SUBTITLE
            Text(
              "Start your first trip and track expenses, members and settlements easily.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 32),

            /// CREATE TRIP BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: onCreateTrip,
                icon: const Icon(Icons.add),
                label: const Text(
                  "Create Trip",
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 4,
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// HELPER TEXT
            Text(
              "You can add members and expenses later",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}