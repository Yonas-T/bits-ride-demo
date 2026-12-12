import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/models.dart';
import '../ride_providers.dart';

/// Motion — AnimatedSwitcher fades from the old card to the new
/// one each time the trip status changes. Each child needs its own key.
class TripStatusPanel extends ConsumerWidget {
  const TripStatusPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(tripStatusProvider);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return AnimatedSwitcher(
      duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 300),
      switchInCurve: Curves.easeOut,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SizeTransition(sizeFactor: animation, child: child),
      ),
      // Exhaustive switch over the sealed TripStatus (Part A).
      child: switch (status) {
        Idle() => const SizedBox.shrink(key: ValueKey('idle')),
        Searching() => const _StatusCard(
            key: ValueKey('searching'),
            leading: PulsingDot(),
            title: 'Finding a driver…',
            subtitle: 'This usually takes under a minute',
          ),
        DriverAssigned(:final driver, :final etaMin) => _StatusCard(
            key: const ValueKey('assigned'),
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: '${driver.name} · $etaMin min away',
            subtitle: driver.car,
          ),
        OnTrip(:final destination) => _StatusCard(
            key: const ValueKey('on-trip'),
            leading: const Icon(Icons.navigation, size: 32),
            title: 'On your way',
            subtitle: 'To ${destination.name}',
          ),
        Completed(:final fareSantim) => _StatusCard(
            key: const ValueKey('completed'),
            leading: const Icon(Icons.check_circle, size: 32),
            title: 'You have arrived',
            subtitle: 'Paid ${fareSantim.etb}',
          ),
      },
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
  });

  final Widget leading;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: leading,
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}

/// Motion (explicit) — an AnimationController that repeats.
/// The State needs a ticker: SingleTickerProviderStateMixin (a mixin, Part A).
class PulsingDot extends StatefulWidget {
  const PulsingDot({super.key});

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  )..repeat(reverse: true);

  late final Animation<double> _scale = Tween(begin: 0.8, end: 1.2).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
  );

  @override
  void dispose() {
    _controller.dispose(); // always clean up controllers
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dot = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.local_taxi, color: cs.primary, size: 20),
    );
    if (MediaQuery.disableAnimationsOf(context)) return dot;
    return ScaleTransition(scale: _scale, child: dot);
  }
}
