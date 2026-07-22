import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/neon_components.dart';

class QualityAnalysisScreen extends StatelessWidget {
  const QualityAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final metrics = [
      _MetricCard(label: 'Average rating', value: '4.8/5', detail: 'Steady improvement'),
      _MetricCard(label: 'Uptime', value: '99.9%', detail: 'Reliable service'),
      _MetricCard(label: 'Response time', value: '1.6s', detail: 'Faster than target'),
    ];
    return NeonPageScaffold(
      title: 'Quality analysis',
      subtitle: 'Usability and reliability metrics',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: metrics
                  .map((metric) => SizedBox(
                        width: 160,
                        child: _MetricTile(metric: metric, accent: NeonColors.cyan),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Performance trend',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final value in [0.7, 0.95, 0.82, 0.99])
                        Expanded(child: _NeonBar(value: value, color: NeonColors.green)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ImpactAnalysisScreen extends StatelessWidget {
  const ImpactAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final metrics = [
      _MetricCard(label: 'Cases reported', value: '184', detail: 'Supported this month'),
      _MetricCard(label: 'Resolved', value: '142', detail: 'Outcomes shared'),
      _MetricCard(label: 'Funds raised', value: '  24k', detail: 'Community support'),
    ];
    return NeonPageScaffold(
      title: 'Impact analysis',
      subtitle: 'Real-world outcomes and reach',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: metrics
                  .map((metric) => SizedBox(
                        width: 160,
                        child: _MetricTile(metric: metric, accent: NeonColors.purple),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Community reach',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final value in [0.6, 0.85, 0.72, 0.9])
                        Expanded(child: _NeonBar(value: value, color: NeonColors.cyan)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Metric glass tile with neon accent value
class _MetricTile extends StatelessWidget {
  final _MetricCard metric;
  final Color accent;

  const _MetricTile({required this.metric, required this.accent});

  @override
  Widget build(BuildContext context) {
    return NeonCard(
      glow: accent,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(metric.label,
              style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 8),
          Text(metric.value,
              style: GoogleFonts.poppins(
                  color: accent, fontWeight: FontWeight.w700, fontSize: 20)),
          const SizedBox(height: 4),
          Text(metric.detail,
              style: GoogleFonts.poppins(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}

/// Vertical neon glow bar for the mini charts
class _NeonBar extends StatelessWidget {
  final double value;
  final Color color;

  const _NeonBar({required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(.10)),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: FractionallySizedBox(
          widthFactor: 1,
          heightFactor: value,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [color.withOpacity(.6), color],
              ),
              boxShadow: [
                BoxShadow(color: color.withOpacity(.4), blurRadius: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricCard {
  final String label;
  final String value;
  final String detail;
  _MetricCard({required this.label, required this.value, required this.detail});
}