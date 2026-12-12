import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';

final savedPlacesProvider = Provider<List<Place>>(
  (ref) => const [Place('Home'), Place('Work'), Place('BITS College')],
);

class RideRequestNotifier extends Notifier<RideRequest> {
  @override
  RideRequest build() => const RideRequest();

  void setDropoff(Place place) => state = state.copyWith(dropoff: place);

  void chooseType(RideType type) => state = state.copyWith(type: type);
}

final rideRequestProvider =
    NotifierProvider<RideRequestNotifier, RideRequest>(RideRequestNotifier.new);

class TripStatusNotifier extends Notifier<TripStatus> {
  final _timers = <Timer>[];

  @override
  TripStatus build() {
    ref.onDispose(_stopTimers);
    return const Idle();
  }

  void requestRide(RideRequest request) {
    _stopTimers();
    state = const Searching();
    _after(3, const DriverAssigned(Driver('Selam T.', 'Toyota Vitz · 3-A 12345'), 4));
    _after(7, OnTrip(request.dropoff ?? const Place('BITS College')));
    _after(11, Completed(request.type.fareSantim));
  }

  void cancel() {
    _stopTimers();
    state = const Idle();
  }

  void _after(int seconds, TripStatus next) =>
      _timers.add(Timer(Duration(seconds: seconds), () => state = next));

  void _stopTimers() {
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
  }
}

final tripStatusProvider =
    NotifierProvider<TripStatusNotifier, TripStatus>(TripStatusNotifier.new);
