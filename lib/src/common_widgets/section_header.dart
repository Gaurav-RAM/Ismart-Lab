// lib/widgets/common/section_header.dart
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String overline;
  final String title;
  final String subtitle;
  final TextAlign align;
  const SectionHeader({
    super.key,
    required this.overline,
    required this.title,
    required this.subtitle,
    this.align = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final cross = align == TextAlign.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    return Column(
      crossAxisAlignment: cross,
      children: [
        Text(overline,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: cs.primary)),
        const SizedBox(height: 4),
        Text(title, textAlign: align,
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(subtitle, textAlign: align,
            style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
