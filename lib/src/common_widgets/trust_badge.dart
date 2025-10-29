// lib/widgets/common/trust_badge.dart
import 'package:flutter/material.dart';
import 'surfaces.dart';

class TrustBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const TrustBadge({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLowest ?? surfaceCardColor(context),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: cs.primary),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
