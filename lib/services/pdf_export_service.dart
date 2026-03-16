import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/dna_file_info.dart';
import '../models/snp_result.dart';

class PdfExportService {
  static const _navy = PdfColor.fromInt(0xFF1A365D);
  static const _blue = PdfColor.fromInt(0xFF2B6CB0);
  static const _textPrimary = PdfColor.fromInt(0xFF1A202C);
  static const _textSecondary = PdfColor.fromInt(0xFF718096);
  static const _textMuted = PdfColor.fromInt(0xFFA0AEC0);
  static const _border = PdfColor.fromInt(0xFFE2E8F0);
  static const _surface = PdfColor.fromInt(0xFFF0F4F8);
  static const _danger = PdfColor.fromInt(0xFFC53030);
  static const _warning = PdfColor.fromInt(0xFFDD6B20);
  static const _success = PdfColor.fromInt(0xFF2F855A);

  static PdfColor _riskColor(String riskLevel) {
    switch (riskLevel) {
      case 'elevated':
        return _danger;
      case 'moderate':
        return _warning;
      case 'normal':
      case 'low':
        return _success;
      case 'info':
        return _blue;
      default:
        return _textMuted;
    }
  }

  static Future<void> exportReport({
    required DnaFileInfo fileInfo,
    required List<SnpResult> results,
    required Map<String, int> riskCounts,
  }) async {
    final pdf = pw.Document(
      title: 'Raw DNA Health Report',
      author: 'Raw DNA Health Analyses',
    );
    final now = DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final sorted = List<SnpResult>.from(results)
      ..sort((a, b) => b.magnitude.compareTo(a.magnitude));

    // Single MultiPage — header, stat summary, then all result cards
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(36),
        header: (context) => pw.Column(
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Raw DNA Health Analyses',
                    style: pw.TextStyle(
                        fontSize: 9,
                        color: _textMuted,
                        fontWeight: pw.FontWeight.bold)),
                pw.Text(dateStr,
                    style:
                        const pw.TextStyle(fontSize: 9, color: _textMuted)),
              ],
            ),
            pw.SizedBox(height: 6),
            pw.Divider(color: _border),
            pw.SizedBox(height: 8),
          ],
        ),
        footer: (context) => pw.Column(
          children: [
            pw.Divider(color: _border),
            pw.SizedBox(height: 4),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'For educational purposes only. Not medical advice.',
                  style: const pw.TextStyle(fontSize: 7, color: _textMuted),
                ),
                pw.Text(
                  'Page ${context.pageNumber}',
                  style: const pw.TextStyle(fontSize: 7, color: _textMuted),
                ),
              ],
            ),
          ],
        ),
        build: (context) => [
          // ── Title (matches results screen header) ──
          pw.Text(
            'Your Health Report',
            style: pw.TextStyle(
              fontSize: 28,
              fontWeight: pw.FontWeight.bold,
              color: _navy,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            '${fileInfo.fileName}  •  ${sorted.length} markers analyzed',
            style: const pw.TextStyle(fontSize: 11, color: _textSecondary),
          ),
          pw.SizedBox(height: 16),

          // ── Stat cards row ──
          _buildStatRow(riskCounts, sorted.length),
          pw.SizedBox(height: 20),

          // ── Disclaimer ──
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: _warning, width: 0.5),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Text(
              'DISCLAIMER: This report is for informational and educational purposes only. '
              'It is NOT a medical device, diagnostic tool, or substitute for professional '
              'medical advice. Do NOT make medical decisions based solely on these results. '
              'Always consult a qualified healthcare professional.',
              style: const pw.TextStyle(
                fontSize: 7,
                color: _textSecondary,
                lineSpacing: 2,
              ),
            ),
          ),
          pw.SizedBox(height: 16),

          // ── All result cards ──
          ...sorted.map((r) => _buildResultCard(r)),
        ],
      ),
    );

    final bytes = await pdf.save();
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'RawDNA_HealthReport_$dateStr.pdf',
    );
  }

  // ── Stat cards row matching website ──
  static pw.Widget _buildStatRow(Map<String, int> riskCounts, int total) {
    final elevated = riskCounts['elevated'] ?? 0;
    final moderate = riskCounts['moderate'] ?? 0;
    final normalLow =
        (riskCounts['normal'] ?? 0) + (riskCounts['low'] ?? 0);
    final info = riskCounts['info'] ?? 0;

    final stats = [
      ('Total Markers', '$total', _blue),
      ('Elevated', '$elevated', _danger),
      ('Moderate', '$moderate', _warning),
      ('Normal/Low', '$normalLow', _success),
      ('Info', '$info', _blue),
    ];

    return pw.Row(
      children: stats
          .map((s) => pw.Expanded(
                child: pw.Container(
                  margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                  padding: const pw.EdgeInsets.symmetric(
                      horizontal: 8, vertical: 10),
                  decoration: pw.BoxDecoration(
                    color: _surface,
                    borderRadius: pw.BorderRadius.circular(8),
                    border: pw.Border.all(color: _border, width: 0.5),
                  ),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        s.$2,
                        style: pw.TextStyle(
                          fontSize: 18,
                          fontWeight: pw.FontWeight.bold,
                          color: s.$3,
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        s.$1,
                        style: const pw.TextStyle(
                            fontSize: 7, color: _textSecondary),
                        textAlign: pw.TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }

  // ── Result card — mirrors the website ResultCard widget ──
  static pw.Widget _buildResultCard(SnpResult result) {
    final risk = _riskColor(result.riskLevel);

    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      padding: const pw.EdgeInsets.all(14),
      decoration: pw.BoxDecoration(
        color: PdfColors.white,
        border: pw.Border.all(color: _border, width: 0.5),
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Row 1: color bar + trait + risk badge
          pw.Row(
            children: [
              pw.Container(
                width: 3,
                height: 28,
                margin: const pw.EdgeInsets.only(right: 10),
                decoration: pw.BoxDecoration(
                  color: risk,
                  borderRadius: pw.BorderRadius.circular(2),
                ),
              ),
              pw.Expanded(
                child: pw.Text(
                  result.trait,
                  style: pw.TextStyle(
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                    color: _textPrimary,
                  ),
                ),
              ),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: pw.BoxDecoration(
                  color: risk,
                  borderRadius: pw.BorderRadius.circular(10),
                ),
                child: pw.Text(
                  result.riskLevel.toUpperCase(),
                  style: pw.TextStyle(
                    fontSize: 7,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.white,
                  ),
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 6),

          // Row 2: rsid, genotype box, gene, magnitude dots
          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 13),
            child: pw.Row(
              children: [
                pw.Text(
                  result.rsid,
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: _textMuted,
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: pw.BoxDecoration(
                    borderRadius: pw.BorderRadius.circular(4),
                    border: pw.Border.all(color: risk, width: 0.5),
                  ),
                  child: pw.Text(
                    result.genotype,
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                      color: risk,
                    ),
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Text(
                  result.gene,
                  style: const pw.TextStyle(
                      fontSize: 9, color: _textSecondary),
                ),
                pw.Spacer(),
                if (result.magnitude > 0)
                  ...List.generate(
                    result.magnitude.clamp(0, 5),
                    (_) => pw.Container(
                      width: 5,
                      height: 5,
                      margin: const pw.EdgeInsets.only(left: 2),
                      decoration: pw.BoxDecoration(
                        color: risk,
                        shape: pw.BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          pw.SizedBox(height: 6),

          // Row 3: summary text
          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 13),
            child: pw.Text(
              result.summary,
              style: const pw.TextStyle(
                fontSize: 9,
                color: _textSecondary,
                lineSpacing: 2.5,
              ),
            ),
          ),
          pw.SizedBox(height: 4),

          // Row 4: category label (right-aligned)
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              result.category,
              style: const pw.TextStyle(fontSize: 8, color: _textMuted),
            ),
          ),
        ],
      ),
    );
  }
}
