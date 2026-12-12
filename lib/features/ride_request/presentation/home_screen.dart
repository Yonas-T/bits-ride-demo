import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import '../../../domain/models.dart';
import 'ride_providers.dart';
import 'widgets/map_card.dart';
import 'widgets/ride_type_card.dart';
import 'widgets/trip_status_panel.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final places = ref.watch(savedPlacesProvider);
    final request = ref.watch(rideRequestProvider);
    final status = ref.watch(tripStatusProvider);
    final busy = status is! Idle && status is! Completed;

    ref.listen<TripStatus>(tripStatusProvider, (previous, next) {
      if (next is Completed) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Trip completed · paid ${next.fareSantim.etb}')),
        );
      }
    });

    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Ride')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.m),
        children: [
          const MapCard(),
          const SizedBox(height: AppSpacing.m),
          Text('Where to?', style: tt.titleLarge),
          const SizedBox(height: AppSpacing.s),
          Wrap(
            spacing: AppSpacing.s,
            children: [
              for (final p in places)
                ChoiceChip(
                  label: Text(p.name),
                  selected: request.dropoff?.name == p.name,
                  // read → act once, in a callback
                  onSelected: busy
                      ? null
                      : (_) => ref.read(rideRequestProvider.notifier).setDropoff(p),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          Row(children: [
            for (final type in RideType.values) ...[
              Expanded(
                child: RideTypeCard(
                  type: type,
                  selected: request.type == type,
                  onTap: busy
                      ? null
                      : () => ref.read(rideRequestProvider.notifier).chooseType(type),
                ),
              ),
              if (type != RideType.values.last) const SizedBox(width: AppSpacing.s),
            ],
          ]),
          const SizedBox(height: AppSpacing.m),
          FilledButton.icon(
            icon: const Icon(Icons.local_taxi),
            label: Text(request.dropoff == null
                ? 'Choose where to go'
                : 'Request ${request.type.label} · ${request.type.fareSantim.etb}'),
            onPressed: request.dropoff == null || busy
                ? null
                : () => ref.read(tripStatusProvider.notifier).requestRide(request),
          ),
          if (busy)
            TextButton(
              onPressed: () => ref.read(tripStatusProvider.notifier).cancel(),
              child: const Text('Cancel ride'),
            ),
          const SizedBox(height: AppSpacing.m),
          const TripStatusPanel(),
        ],
      ),
    );
  }
}
