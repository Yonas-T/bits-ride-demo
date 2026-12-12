import '../../../domain/models.dart';
import '../../../domain/trip_repository.dart';

class FakeTripRepository implements TripRepository {
  static const _trips = [
    Trip(id: 't1', destination: 'BITS College', fareSantim: 18000, date: 'Mon 8 Dec'),
    Trip(id: 't2', destination: 'Bole Airport', fareSantim: 42000, date: 'Sat 6 Dec'),
    Trip(id: 't3', destination: 'Merkato', fareSantim: 23000, date: 'Thu 4 Dec'),
    Trip(id: 't4', destination: 'Piassa', fareSantim: 15000, date: 'Tue 2 Dec'),
  ];

  @override
  Future<List<Trip>> history() async {
    await Future<void>.delayed(const Duration(seconds: 1)); // fake network
    return _trips;
  }

  @override
  Future<Trip> byId(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return _trips.firstWhere(
      (t) => t.id == id,
      orElse: () => throw StateError('No trip with id $id'),
    );
  }
}
