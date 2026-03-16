import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/theme.dart';
import '../config/constants.dart';
import '../models/snp_result.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/risk_badge.dart';
import '../utils/analytics_utils.dart';

class SnpDetailScreen extends StatelessWidget {
  final SnpResult result;

  const SnpDetailScreen({super.key, required this.result});

  Color _getRiskColor() {
    return AppConstants.riskColors[result.riskLevel] ?? AppTheme.textMuted;
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    AnalyticsUtils.trackSnpDetailView(result.rsid, result.category);

    final riskColor = _getRiskColor();
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppTheme.primaryNavy),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          result.rsid,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryNavy,
          ),
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 800;
          final horizontalPadding = isWide ? 80.0 : 20.0;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      const AdBannerWidget(placement: 'top'),
                      const SizedBox(height: 16),

                      // Main Info Card
                      _buildMainInfoCard(riskColor)
                          .animate().fadeIn(duration: 400.ms),
                      const SizedBox(height: 20),

                      // Gene Function (if available)
                      if (result.geneFunction.isNotEmpty)
                        _buildSection(
                          'Gene Function',
                          result.geneFunction,
                          icon: Icons.biotech_rounded,
                          iconColor: AppTheme.accentCyan,
                        ).animate().fadeIn(delay: 50.ms, duration: 400.ms),
                      if (result.geneFunction.isNotEmpty)
                        const SizedBox(height: 20),

                      // Health Briefing (Summary)
                      _buildSection(
                        'Health Briefing',
                        result.summary,
                        icon: Icons.description_rounded,
                        iconColor: AppTheme.primaryBlue,
                      ).animate().fadeIn(delay: 100.ms, duration: 400.ms),
                      const SizedBox(height: 20),

                      // Actionable Recommendations
                      if (result.actionableRecommendations.isNotEmpty)
                        _buildBulletSection(
                          'What You Can Do',
                          result.actionableRecommendations,
                          icon: Icons.checklist_rounded,
                          iconColor: AppTheme.success,
                        ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
                      if (result.actionableRecommendations.isNotEmpty)
                        const SizedBox(height: 20),

                      // Drug Interactions
                      if (result.drugInteractions.isNotEmpty)
                        _buildBulletSection(
                          'Drug Interactions',
                          result.drugInteractions,
                          icon: Icons.medication_rounded,
                          iconColor: AppTheme.warning,
                          badgeColor: AppTheme.warningLight,
                        ).animate().fadeIn(delay: 250.ms, duration: 400.ms),
                      if (result.drugInteractions.isNotEmpty)
                        const SizedBox(height: 20),

                      // Population Frequency
                      if (result.populationFrequency.isNotEmpty)
                        _buildSection(
                          'Population Frequency',
                          result.populationFrequency,
                          icon: Icons.people_rounded,
                          iconColor: AppTheme.primaryBlue,
                        ).animate().fadeIn(delay: 300.ms, duration: 400.ms),
                      if (result.populationFrequency.isNotEmpty)
                        const SizedBox(height: 20),

                      // Related SNPs
                      if (result.relatedSnps.isNotEmpty)
                        _buildChipSection(
                          'Related Genetic Markers',
                          result.relatedSnps,
                          icon: Icons.hub_rounded,
                        ).animate().fadeIn(delay: 350.ms, duration: 400.ms),
                      if (result.relatedSnps.isNotEmpty)
                        const SizedBox(height: 20),

                      const AdBannerWidget(placement: 'inline'),
                      const SizedBox(height: 20),

                      // Source References
                      if (result.sourceUrls.isNotEmpty)
                        _buildSourcesSection()
                            .animate().fadeIn(delay: 400.ms, duration: 400.ms),
                      if (result.sourceUrls.isNotEmpty)
                        const SizedBox(height: 20),

                      // SNPedia Link
                      _buildSnpediaLink()
                          .animate().fadeIn(delay: 450.ms, duration: 400.ms),
                      const SizedBox(height: 24),

                      const DisclaimerBanner(),
                      const SizedBox(height: 16),
                      const AdBannerWidget(placement: 'bottom'),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMainInfoCard(Color riskColor) {
    return Container(
      width: double.infinity,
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.rsid,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (result.gene.isNotEmpty)
                      Text(
                        'Gene: ${result.gene}',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      result.trait,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              RiskBadge(riskLevel: result.riskLevel),
            ],
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: AppTheme.borderColor),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(child: _buildInfoItem('Category', result.category)),
              Expanded(child: _buildInfoItem('Magnitude', '${result.magnitude}')),
            ],
          ),
          const SizedBox(height: 16),

          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: riskColor.withAlpha(15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: riskColor.withAlpha(50)),
              ),
              child: Column(
                children: [
                  Text(
                    'YOUR GENOTYPE',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: AppTheme.textMuted,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    result.genotype,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: riskColor,
                      letterSpacing: 8,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.inter(
            fontSize: 11,
            color: AppTheme.textMuted,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 16,
            color: AppTheme.primaryNavy,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildSection(String title, String content, {
    IconData? icon,
    Color? iconColor,
  }) {
    return Container(
      width: double.infinity,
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
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: (iconColor ?? AppTheme.primaryBlue).withAlpha(15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: iconColor ?? AppTheme.primaryBlue),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryNavy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            content,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppTheme.textSecondary,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletSection(String title, List<String> items, {
    IconData? icon,
    Color? iconColor,
    Color? badgeColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: badgeColor ?? AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderColor),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: (iconColor ?? AppTheme.primaryBlue).withAlpha(15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: iconColor ?? AppTheme.primaryBlue),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryNavy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(top: 8, right: 12),
                  decoration: BoxDecoration(
                    color: iconColor ?? AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Expanded(
                  child: Text(
                    item,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildChipSection(String title, List<String> items, {IconData? icon}) {
    return Container(
      width: double.infinity,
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
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withAlpha(15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: AppTheme.primaryBlue),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryNavy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((rsid) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.accentLight,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.primaryBlue.withAlpha(30)),
              ),
              child: Text(
                rsid,
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 13,
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSourcesSection() {
    return Container(
      width: double.infinity,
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
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withAlpha(15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.source_rounded, size: 18, color: AppTheme.primaryBlue),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Research Sources',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryNavy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...result.sourceUrls.asMap().entries.map((entry) {
            final url = entry.value;
            final displayUrl = url.length > 60 ? '${url.substring(0, 57)}...' : url;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => _launchUrl(url),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.link_rounded, size: 16, color: AppTheme.primaryBlue),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          displayUrl,
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 12,
                            color: AppTheme.primaryBlue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSnpediaLink() {
    return InkWell(
      onTap: () => _launchUrl('${AppConstants.snpediaBaseUrl}${result.rsid}'),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.primaryBlue.withAlpha(50)),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppTheme.accentLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.open_in_new_rounded,
                color: AppTheme.primaryBlue,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'View on SNPedia',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'snpedia.com/index.php/${result.rsid}',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppTheme.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
