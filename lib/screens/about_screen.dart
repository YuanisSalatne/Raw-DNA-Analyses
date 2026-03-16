import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/theme.dart';
import '../config/constants.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/dna_icons.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded,
              color: AppTheme.primaryNavy),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'About',
          style: GoogleFonts.inter(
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
                  padding:
                      EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      const AdBannerWidget(placement: 'top'),
                      const SizedBox(height: 24),

                      // App Identity
                      Center(
                        child: Column(
                          children: [
                            DnaIcons.helix(
                              size: 64,
                              color: AppTheme.primaryBlue,
                            )
                                .animate()
                                .fadeIn(duration: 500.ms)
                                .scale(begin: const Offset(0.8, 0.8)),
                            const SizedBox(height: 16),
                            Text(
                              'Raw DNA Health Analyses',
                              style: GoogleFonts.inter(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.primaryNavy,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.accentLight,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppTheme.primaryBlue.withAlpha(40),
                                ),
                              ),
                              child: Text(
                                'Version 1.0.0',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 13,
                                  color: AppTheme.primaryBlue,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),

                      _buildSection(
                        'About Raw DNA Health Analyses',
                        'Raw DNA Health Analyses is a free, privacy-first web application that analyzes '
                            'your raw DNA data from consumer genetic testing services like 23andMe, '
                            'AncestryDNA, MyHeritage, and others. It provides personalized health '
                            'insights based on your genetic variants (SNPs) by cross-referencing '
                            'your genotype data with established genetic research databases.\n\n'
                            'Our mission is to make genetic health information accessible to everyone '
                            'while keeping your most personal data \u2014 your DNA \u2014 completely private.',
                      ).animate().fadeIn(delay: 100.ms, duration: 400.ms),

                      _buildSection(
                        'Data Sources',
                        'Raw DNA Health Analyses references the following established genetic research '
                            'databases to provide health insights:\n\n'
                            'SNPedia (snpedia.com)\n'
                            'A wiki-based database of SNPs and their medical, phenotypic, and '
                            'genealogical associations. SNPedia aggregates information from '
                            'peer-reviewed scientific publications.\n\n'
                            'ClinVar (ncbi.nlm.nih.gov/clinvar)\n'
                            'A freely accessible public archive of reports on the relationships '
                            'among human genetic variants and phenotypes, maintained by the '
                            'National Center for Biotechnology Information (NCBI).\n\n'
                            'GWAS Catalog (ebi.ac.uk/gwas)\n'
                            'The NHGRI-EBI Catalog of Genome-Wide Association Studies provides '
                            'a curated collection of published genome-wide association studies.',
                      ).animate().fadeIn(delay: 200.ms, duration: 400.ms),

                      _buildSection(
                        'Technology',
                        'Raw DNA Health Analyses is built with Flutter for the web, ensuring a fast and '
                            'responsive experience across all modern browsers. All DNA analysis is '
                            'performed entirely client-side \u2014 your data never leaves your browser.\n\n'
                            'Key technical details:\n\n'
                            '\u2022 Framework: Flutter Web (Dart)\n'
                            '\u2022 Analysis Engine: Client-side Dart compiled to JavaScript\n'
                            '\u2022 SNP Database: Bundled with the application, no network requests\n'
                            '\u2022 Supported Formats: 23andMe, AncestryDNA, MyHeritage, FTDNA\n'
                            '\u2022 Browser Support: Chrome, Firefox, Safari, Edge',
                      ).animate().fadeIn(delay: 300.ms, duration: 400.ms),

                      _buildSection(
                        'How the Analysis Works',
                        '1. File Parsing: Your raw DNA file is read directly by your browser '
                            'using the File API. The file never leaves your device.\n\n'
                            '2. SNP Extraction: The parser identifies individual SNPs from your file, '
                            'each identified by its rsID and your specific genotype.\n\n'
                            '3. Database Matching: Your SNPs are compared against a curated database '
                            'of health-relevant genetic variants bundled with the application.\n\n'
                            '4. Risk Assessment: For each matched SNP, the application evaluates your '
                            'genotype against known associations to determine a risk level.\n\n'
                            '5. Report Generation: All matched results are compiled into an interactive '
                            'health report. The entire process typically takes just a few seconds.',
                      ),

                      _buildSection(
                        'Open Source',
                        'Raw DNA Health Analyses is committed to transparency. The client-side analysis '
                            'engine and SNP matching logic are designed to be auditable so that '
                            'users and researchers can verify exactly how genetic data is processed.',
                      ),

                      // GitHub link
                      _buildLinkCard(
                        'View on GitHub',
                        AppConstants.githubUrl,
                        Icons.code_rounded,
                      ),
                      const SizedBox(height: 24),

                      _buildDisclaimerSection(),

                      _buildSection(
                        'Version Information',
                        'Application: Raw DNA Health Analyses\n'
                            'Version: 1.0.0\n'
                            'Platform: Flutter Web\n'
                            'Analysis Engine: Client-side Dart/JS\n'
                            'SNP Database Version: 2026.03\n'
                            'Last Database Update: March 2026',
                      ),

                      const DisclaimerBanner(),
                      const SizedBox(height: 16),
                      const AdBannerWidget(placement: 'bottom'),
                      const SizedBox(height: 48),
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

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Container(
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
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryNavy,
              ),
            ),
            const SizedBox(height: 12),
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
      ),
    );
  }

  Widget _buildLinkCard(String label, String url, IconData icon) {
    return InkWell(
      onTap: () => launchUrl(Uri.parse(url)),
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
              child: Icon(icon, color: AppTheme.primaryBlue, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    url,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppTheme.textMuted,
                    ),
                    overflow: TextOverflow.ellipsis,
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

  Widget _buildDisclaimerSection() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.dangerLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.danger.withAlpha(40)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: AppTheme.danger,
                  size: 24,
                ),
                const SizedBox(width: 10),
                Text(
                  'Medical Disclaimer',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.danger,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Raw DNA Health Analyses is intended for educational and informational purposes only. '
              'It is NOT a medical device, NOT a diagnostic tool, NOT a clinical laboratory test, '
              'and NOT a substitute for professional medical advice, diagnosis, or treatment.\n\n'
              'This tool has NOT been evaluated, cleared, or approved by the FDA (U.S. Food and Drug '
              'Administration) or any other regulatory body. It is not intended to diagnose, treat, '
              'cure, or prevent any disease or health condition.\n\n'
              'The health insights provided are based on published research and population-level '
              'statistical associations. They do NOT constitute a medical diagnosis. Consumer '
              'genotyping services (23andMe, AncestryDNA, etc.) analyze only a small fraction '
              'of your ~3 billion base pairs. Many important variants may not be captured.\n\n'
              'Important considerations:\n\n'
              '\u2022 Do NOT make medical, dietary, or lifestyle decisions based solely on these results\n'
              '\u2022 Always consult with a qualified healthcare professional before acting on any findings\n'
              '\u2022 Consider consulting a board-certified genetic counselor for proper interpretation\n'
              '\u2022 Genetic risk is one factor among many \u2014 environment, lifestyle, epigenetics, '
              'and gene-gene interactions all play significant roles\n'
              '\u2022 A "normal" result does NOT guarantee absence of disease\n'
              '\u2022 An "elevated risk" result does NOT mean you will develop the condition\n'
              '\u2022 Genetic research is an evolving field \u2014 risk assessments may change as new '
              'studies are published\n'
              '\u2022 This tool does not account for family history, medical history, or other clinical factors\n'
              '\u2022 Results are not protected health information under HIPAA\n'
              '\u2022 Your genetic information is protected under the Genetic Information '
              'Nondiscrimination Act (GINA) in employment and health insurance contexts',
              style: GoogleFonts.inter(
                fontSize: 15,
                color: AppTheme.textSecondary,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
