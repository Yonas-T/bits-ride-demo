import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import '../../../../domain/models.dart';

/// Motion (implicit) — AnimatedContainer animates colour,
/// border and corner radius when `selected` changes.
class RideTypeCard extends StatelessWidget {
  const RideTypeCard({
    super.key,
    required this.type,
    required this.selected,
    required this.onTap,
  });

  final RideType type;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(AppSpacing.m),
        decoration: BoxDecoration(
          color: selected ? cs.primaryContainer : cs.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(selected ? 24 : 12),
          border: Border.all(
            color: selected ? cs.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(type == RideType.economy ? Icons.directions_car : Icons.airport_shuttle),
            const SizedBox(height: AppSpacing.s),
            Text(type.label, style: tt.titleMedium),
            Text(type.fareSantim.etb, style: tt.bodyMedium),
          ],
        ),
      ),
    );
  }
}
