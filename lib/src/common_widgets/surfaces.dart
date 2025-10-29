// lib/widgets/common/surfaces.dart
import 'package:flutter/material.dart';

Color surfaceCardColor(BuildContext context) {
  final cs = Theme.of(context).colorScheme;
  return (cs.surfaceContainerHigh ??
      Color.alphaBlend(cs.primary.withOpacity(0.04), cs.surface));
}
