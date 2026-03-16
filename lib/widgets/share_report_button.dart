import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../config/theme.dart';
import '../models/snp_result.dart';
import '../utils/analytics_utils.dart';

class ShareReportButton extends StatelessWidget {
  final List<SnpResult> results;
  final int totalMarkers;

  const ShareReportButton({
    super.key,
    required this.results,
    required this.totalMarkers,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => _shareReport(),
      backgroundColor: AppTheme.accent,
      foregroundColor: AppTheme.background,
      icon: const Icon(Icons.share),
      label: const Text('Share', style: TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  void _shareReport() {
    final elevated =
        results.where((r) => r.riskLevel == 'elevated').length;
    final moderate =
        results.where((r) => r.riskLevel == 'moderate').length;

    final text = 'I just analyzed my DNA with GenomeInsight!\n\n'
        '$totalMarkers health markers analyzed\n'
        '$elevated elevated findings\n'
        '$moderate moderate findings\n\n'
        'Get your free report at https://genomeinsight.app\n'
        '100% private — runs entirely in your browser.';

    Share.share(text, subject: 'My GenomeInsight DNA Report');
    AnalyticsUtils.trackShare('share_button');
  }
}
