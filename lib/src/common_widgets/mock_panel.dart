// lib/widgets/common/mock_panel.dart
import 'package:flutter/material.dart';
import 'surfaces.dart';

class MockPanel extends StatelessWidget {
  final String title;
  final IconData icon;
  final double gradientStartOpacity;
  const MockPanel({
    super.key,
    required this.title,
    required this.icon,
    required this.gradientStartOpacity,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [cs.primary.withOpacity(gradientStartOpacity), cs.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: cs.primary),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 90,
                    color: surfaceCardColor(context),
                    child: const Center(child: Icon(Icons.image, size: 28)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 90,
                    color: surfaceCardColor(context),
                    child: const Center(child: Icon(Icons.bar_chart, size: 28)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
