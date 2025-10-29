// lib/src/shared/common_widgets/workflow.dart
import 'package:flutter/material.dart';
import 'surfaces.dart';
import 'section_header.dart';
import 'feature_tile.dart' show FeatureTile; // use the canonical tile

class FeaturesAndWorkflowSection extends StatelessWidget {
  const FeaturesAndWorkflowSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    int featureCols() => w >= 1100 ? 3 : w >= 720 ? 2 : 1;

    const features = <FeatureTileData>[
      FeatureTileData(Icons.event_available, 'Online Appointments'),
      FeatureTileData(Icons.verified_user, 'Role‑Based Access'),
      FeatureTileData(Icons.local_shipping, 'Home Sample Collection'),
      FeatureTileData(Icons.playlist_add_check, 'Custom Test Catalog'),
      FeatureTileData(Icons.domain, 'Multi‑Lab Management'),
      FeatureTileData(Icons.query_stats, 'Advanced Analytics'),
      FeatureTileData(Icons.my_location, 'Real‑Time Geo‑Tracking'),
      FeatureTileData(Icons.update, 'Test Status Updates'),
      FeatureTileData(Icons.reviews, 'Ratings & Reviews'),
      FeatureTileData(Icons.percent, 'Discounts & Promotions'),
      FeatureTileData(Icons.price_change, 'Dynamic Pricing'),
      FeatureTileData(Icons.schedule, 'Appointment Scheduling'),
      FeatureTileData(Icons.payments, 'Multiple Payment Modes'),
      FeatureTileData(Icons.cloud_upload, 'E‑Prescription Upload'),
      FeatureTileData(Icons.compare_arrows, 'Lab Comparison'),
    ];

    return Column(
      children: [
        const SectionHeader(
          overline: 'Features',
          title: 'Lab Management Made Easy & Affordable',
          subtitle:
          'Streamline operations with powerful features designed for efficiency and convenience.',
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: featureCols(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 3.8,
          children: features
              .map((f) => FeatureTile(icon: f.icon, label: f.label))
              .toList(),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.arrow_forward),
            label: const Text("Still exploring? Let’s show how iSmartLab works for your clinic"),
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          overline: 'Workflow',
          title: 'Smooth Operations, Better Customer Experience!',
          subtitle:
          'Optimized steps from booking to reports for effortless operations.',
        ),
        const SizedBox(height: 8),

        // Row 1
        const WorkflowRow(
          left: StepCard(
            step: 'STEP‑1',
            title: 'Easy Test Booking',
            description:
            'Customers select preferred tests and schedule appointments effortlessly.',
            icon: Icons.event_note,
          ),
          right: StepCard(
            step: 'STEP‑2',
            title: 'Home Sample Collection',
            description:
            'Certified collectors visit the customer’s location with real‑time tracking.',
            icon: Icons.biotech_outlined,
          ),
        ),
        const SizedBox(height: 18),

        // Row 2
        const WorkflowRow(
          left: StepCard(
            step: 'STEP‑3',
            title: 'Secure Lab Processing',
            description:
            'Samples processed in accredited labs with rigorous quality assurance.',
            icon: Icons.verified,
          ),
          right: StepCard(
            step: 'STEP‑4',
            title: 'Instant Digital Reports',
            description:
            'Reports delivered via email, SMS, and app for quick access.',
            icon: Icons.receipt_long_outlined,
          ),
        ),
      ],
    );
  }
}

class FeatureTileData {
  final IconData icon;
  final String label;
  const FeatureTileData(this.icon, this.label);
}

class WorkflowRow extends StatelessWidget {
  final StepCard left;
  final StepCard right;
  const WorkflowRow({super.key, required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width >= 780;
    if (!wide) {
      return Column(
        children: const [
          // left, dashed, right for narrow
          SizedBox(height: 4),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: left),
        const SizedBox(width: 16),
        const DashedConnector(),
        const SizedBox(width: 16),
        Expanded(child: right),
      ],
    );
  }
}

class StepCard extends StatelessWidget {
  final String step;
  final String title;
  final String description;
  final IconData icon;
  const StepCard({
    super.key,
    required this.step,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(step,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: cs.outline)),
        const SizedBox(height: 10),
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: cs.primary.withOpacity(0.06),
            shape: BoxShape.circle,
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Icon(icon, color: cs.primary, size: 28),
        ),
        const SizedBox(height: 12),
        Text(title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        Text(
          description,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class DashedDivider extends StatelessWidget {
  final double dashWidth;
  final double gapWidth;
  const DashedDivider({super.key, this.dashWidth = 6, this.gapWidth = 4});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      child: CustomPaint(
        painter: _DashedPainter(
          color: Theme.of(context).colorScheme.outlineVariant,
          dashWidth: dashWidth,
          gapWidth: gapWidth,
          strokeWidth: 1,
        ),
        size: const Size(double.infinity, 1),
      ),
    );
  }
}

class DashedConnector extends StatelessWidget {
  final double dashWidth;
  final double gapWidth;
  const DashedConnector({super.key, this.dashWidth = 8, this.gapWidth = 6});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: 1,
        child: CustomPaint(
          painter: _DashedPainter(
            color: Theme.of(context).colorScheme.outlineVariant,
            dashWidth: dashWidth,
            gapWidth: gapWidth,
            strokeWidth: 1,
          ),
        ),
      ),
    );
  }
}

class _DashedPainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double gapWidth;
  final double strokeWidth;

  _DashedPainter({
    required this.color,
    required this.dashWidth,
    required this.gapWidth,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    double x = 0;
    final y = size.height / 2;
    while (x < size.width) {
      canvas.drawLine(Offset(x, y), Offset(x + dashWidth, y), p);
      x += dashWidth + gapWidth;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedPainter old) =>
      color != old.color ||
          dashWidth != old.dashWidth ||
          gapWidth != old.gapWidth ||
          strokeWidth != old.strokeWidth;
}
