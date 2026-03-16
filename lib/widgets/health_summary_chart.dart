import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config/constants.dart';
import '../config/theme.dart';

class HealthSummaryChart extends StatelessWidget {
  final Map<String, int> riskCounts;

  const HealthSummaryChart({super.key, required this.riskCounts});

  @override
  Widget build(BuildContext context) {
    final total = riskCounts.values.fold<int>(0, (a, b) => a + b);
    if (total == 0) return const SizedBox.shrink();

    final sections = <PieChartSectionData>[];
    final legendItems = <_LegendData>[];

    final entries = [
      ('elevated', 'Elevated'),
      ('moderate', 'Moderate'),
      ('normal', 'Normal'),
      ('low', 'Low'),
      ('info', 'Info'),
    ];

    for (final e in entries) {
      final count = riskCounts[e.$1] ?? 0;
      if (count == 0) continue;
      final color = AppConstants.riskColors[e.$1] ?? AppTheme.textMuted;
      final pct = (count / total * 100).round();

      sections.add(PieChartSectionData(
        value: count.toDouble(),
        color: color,
        radius: 55,
        title: '$pct%',
        titleStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        titlePositionPercentageOffset: 0.55,
      ));

      legendItems.add(_LegendData(label: e.$2, count: count, color: color));
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderColor),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Risk Distribution',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryNavy,
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 420;

              if (isNarrow) {
                return Column(
                  children: [
                    SizedBox(
                      height: 220,
                      width: 220,
                      child: PieChart(
                        PieChartData(
                          sections: sections,
                          centerSpaceRadius: 40,
                          sectionsSpace: 2,
                          borderData: FlBorderData(show: false),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 20,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: legendItems
                          .map((item) => _buildLegendItem(item))
                          .toList(),
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: PieChart(
                      PieChartData(
                        sections: sections,
                        centerSpaceRadius: 40,
                        sectionsSpace: 2,
                        borderData: FlBorderData(show: false),
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: legendItems
                          .map((item) => Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: _buildLegendItem(item),
                              ))
                          .toList(),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(_LegendData item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: item.color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${item.label}: ${item.count}',
          style: GoogleFonts.inter(
            fontSize: 13,
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _LegendData {
  final String label;
  final int count;
  final Color color;

  const _LegendData({
    required this.label,
    required this.count,
    required this.color,
  });
}
