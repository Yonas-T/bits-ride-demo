import 'models.dart';

abstract interface class TripRepository {
  Future<List<Trip>> history();
  Future<Trip> byId(String id);
}
  