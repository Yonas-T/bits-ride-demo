import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import '../../../domain/models.dart';
import 'trips_providers.dart';

/// Opened with /trips/:id from a tap (push) or from a deep link.
class TripDetailScreen extends ConsumerWidget {
  const TripDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(id));
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Trip $id')),
      body: trip.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Trip not found.')),
        data: (t) => Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('To ${t.destination}', style: theme.headlineSmall),
              const SizedBox(height: AppSpacing.s),
              Text(t.date, style: theme.bodyMedium),
              const SizedBox(height: AppSpacing.l),
              Text(t.fareSantim.etb, style: theme.displaySmall),
            ],
          ),
        ),
      ),
    );
  }
}
