import '../models/trip_model.dart';
import 'app_database.dart';

class TripRepository {
  Future<void> addTrip(Trip trip) async {
    final db = await AppDatabase.instance;
    await db.insert('trips', trip.toMap());
  }

  Future<List<Trip>> getAllTrips() async {
    final db = await AppDatabase.instance;
    final result = await db.query(
      'trips',
      orderBy: 'start_date DESC',
    );
    return result.map((e) => Trip.fromMap(e)).toList();
  }
}