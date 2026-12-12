import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models.dart';
import 'trips_providers.dart';

class TripHistoryScreen extends ConsumerWidget {
  const TripHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Your trips')),
      body: trips.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('Could not load your trips.'),
            TextButton(
              onPressed: () => ref.invalidate(tripsProvider),
              child: const Text('Try again'),
            ),
          ]),
        ),
        data: (list) => list.isEmpty
            ? const Center(child: Text('No trips yet. Book your first ride.'))
            : RefreshIndicator(
                onRefresh: () => ref.refresh(tripsProvider.future),
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final t = list[i];
                    return ListTile(
                      leading: const Icon(Icons.place_outlined),
                      title: Text('To ${t.destination}'),
                      subtitle: Text(t.date),
                      trailing: Text(t.fareSantim.etb),
                      onTap: () => context.push('/trips/${t.id}'),
                    );
                  },
                ),
              ),
      ),
    );
  }
}
