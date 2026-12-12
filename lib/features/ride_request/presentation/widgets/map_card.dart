import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/models.dart';
import '../ride_providers.dart';

/// Motion (implicit) — the car moves with AnimatedAlign
/// whenever the trip status changes. We only change the value.
class MapCard extends ConsumerWidget {
  const MapCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(tripStatusProvider);
    final cs = Theme.of(context).colorScheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    final carPosition = switch (status) {
      Idle() || Searching() => const Alignment(0.8, -0.8),
      DriverAssigned() => const Alignment(0.0, 0.0),
      OnTrip() => const Alignment(-0.6, 0.5),
      Completed() => const Alignment(-0.85, 0.8),
    };

    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(children: [
        Center(child: Icon(Icons.map_outlined, size: 72, color: cs.outlineVariant)),
        AnimatedAlign(
          alignment: carPosition,
          duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Icon(Icons.local_taxi, size: 32, color: cs.primary),
          ),
        ),
      ]),
    );
  }
}
