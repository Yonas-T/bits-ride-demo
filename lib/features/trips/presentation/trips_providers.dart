import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';
import '../../../domain/trip_repository.dart';
import '../data/fake_trip_repository.dart';

final tripRepoProvider = Provider<TripRepository>(
  (ref) => FakeTripRepository(),
);

final tripsProvider = FutureProvider<List<Trip>>(
  (ref) => ref.watch(tripRepoProvider).history(),
);

final tripProvider = FutureProvider.family<Trip, String>(
  (ref, id) => ref.watch(tripRepoProvider).byId(id),
);
