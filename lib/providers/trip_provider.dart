import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/trip_repository.dart';
import '../models/trip_model.dart';

final tripProvider =
    StateNotifierProvider<TripNotifier, List<Trip>>((ref) {
  return TripNotifier();
});

class TripNotifier extends StateNotifier<List<Trip>> {
  final _repo = TripRepository();

  TripNotifier() : super([]) {
    loadTrips();
  }

  Future<void> loadTrips() async {
    state = await _repo.getAllTrips();
  }

  Future<void> addTrip(Trip trip) async {
    await _repo.addTrip(trip);
    loadTrips();
  }
}