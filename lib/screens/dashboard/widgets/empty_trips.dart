import 'package:flutter/material.dart';

class EmptyTrips extends StatelessWidget {
  const EmptyTrips({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.flight_takeoff, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No trips yet',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Tap + to create your first trip',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}