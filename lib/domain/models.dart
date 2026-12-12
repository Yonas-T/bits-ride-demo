
class Place {
  const Place(this.name);
  final String name;
}

class Driver {
  const Driver(this.name, this.car);
  final String name;
  final String car;
}

enum RideType {
  economy('Economy', 18000),
  comfort('Comfort', 26000);

  const RideType(this.label, this.fareSantim);
  final String label;
  final int fareSantim; // money as int santim
}

/// The ride being built on the Home screen (immutable: change it with copyWith).
class RideRequest {
  const RideRequest({this.dropoff, this.type = RideType.economy});

  final Place? dropoff;
  final RideType type;

  RideRequest copyWith({Place? dropoff, RideType? type}) => RideRequest(
        dropoff: dropoff ?? this.dropoff,
        type: type ?? this.type,
      );
}

/// A trip is in exactly one state at a time (Part A: sealed classes).
sealed class TripStatus {
  const TripStatus();
}

class Idle extends TripStatus {
  const Idle();
}

class Searching extends TripStatus {
  const Searching();
}

class DriverAssigned extends TripStatus {
  const DriverAssigned(this.driver, this.etaMin);
  final Driver driver;
  final int etaMin;
}

class OnTrip extends TripStatus {
  const OnTrip(this.destination);
  final Place destination;
}

class Completed extends TripStatus {
  const Completed(this.fareSantim);
  final int fareSantim;
}

/// A past trip, shown on the Trips tab.
class Trip {
  const Trip({
    required this.id,
    required this.destination,
    required this.fareSantim,
    required this.date,
  });

  final String id;
  final String destination;
  final int fareSantim;
  final String date;
}

extension Money on int {
  String get etb => 'ETB ${(this / 100).toStringAsFixed(2)}';
}
