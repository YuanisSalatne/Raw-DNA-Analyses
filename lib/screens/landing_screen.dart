import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import '../config/constants.dart';
import '../providers/analysis_provider.dart';
import '../widgets/file_upload_zone.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/dna_icons.dart';
import '../widgets/support_banner.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AnalysisProvider>(context, listen: false);
      provider.addListener(_onProviderStateChange);
    });
  }

  void _onProviderStateChange() {
    if (!mounted) return;
    final provider = Provider.of<AnalysisProvider>(context, listen: false);
    if (provider.state == AnalysisState.parsing ||
        provider.state == AnalysisState.analyzing) {
      Navigator.of(context).pushNamed('/loading');
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 800;
          final horizontalPadding = isWide ? 80.0 : 24.0;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 12),
                      const AdBannerWidget(placement: 'top'),
                      const SizedBox(height: 56),

                      // Hero Section
                      _buildHeroSection(isWide),
                      const SizedBox(height: 56),

                      // File Upload Zone
                      const FileUploadZone(),
                      const SizedBox(height: 48),

                      // Trust Badges
                      _buildTrustBadges(isWide),
                      const SizedBox(height: 24),

                      // Support banner (Patreon)
                      const SupportBanner(),
                      const SizedBox(height: 80),

                      // How It Works
                      _buildHowItWorksSection(isWide),
                      const SizedBox(height: 40),

                      // Mid-content ad
                      const AdBannerWidget(placement: 'inline'),
                      const SizedBox(height: 40),

                      // Health Categories Grid
                      _buildHealthCategoriesSection(isMobile),
                      const SizedBox(height: 40),

                      // Ad after categories
                      const AdBannerWidget(placement: 'inline'),
                      const SizedBox(height: 40),

                      // Disclaimer
                      const DisclaimerBanner(),
                      const SizedBox(height: 24),

                      const AdBannerWidget(placement: 'bottom'),
                      const SizedBox(height: 40),

                      // Footer
                      _buildFooter(),
                      const SizedBox(height: 40),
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

  Widget _buildHeroSection(bool isWide) {
    return Column(
      children: [
        // Custom DNA helix icon
        DnaIcons.helix(
          size: isWide ? 72 : 56,
          color: AppTheme.primaryBlue,
        )
            .animate(onPlay: (controller) => controller.repeat())
            .shimmer(
              duration: 3000.ms,
              color: AppTheme.accentCyan.withAlpha(60),
            ),
        const SizedBox(height: 24),
        Text(
          'Raw DNA Health Analyses',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: isWide ? 44 : 28,
            fontWeight: FontWeight.w800,
            color: AppTheme.primaryNavy,
            letterSpacing: -1.2,
            height: 1.1,
          ),
        ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.15, end: 0),
        const SizedBox(height: 16),
        Text(
          AppConstants.appTagline,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: isWide ? 19 : 15,
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w400,
            height: 1.6,
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
      ],
    );
  }

  Widget _buildTrustBadges(bool isWide) {
    final badges = [
      {'widget': DnaIcons.shield(size: 20, color: AppTheme.primaryBlue), 'label': '100% Private'},
      {'widget': DnaIcons.browser(size: 20, color: AppTheme.primaryBlue), 'label': 'Runs in Browser'},
      {'widget': DnaIcons.metrics(size: 20, color: AppTheme.primaryBlue), 'label': '200+ Health Markers'},
    ];

    return Wrap(
      spacing: isWide ? 24 : 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: badges.asMap().entries.map((entry) {
        final badge = entry.value;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.borderColor),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              badge['widget'] as Widget,
              const SizedBox(width: 10),
              Text(
                badge['label'] as String,
                style: GoogleFonts.inter(
                  color: AppTheme.primaryNavy,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(delay: (300 + entry.key * 150).ms, duration: 500.ms);
      }).toList(),
    );
  }

  Widget _buildHowItWorksSection(bool isWide) {
    final steps = [
      {
        'number': '1',
        'title': 'Upload',
        'widget': DnaIcons.upload(size: 28, color: AppTheme.primaryBlue),
        'description':
            'Drag & drop your raw DNA file from 23andMe, AncestryDNA, or other services.',
      },
      {
        'number': '2',
        'title': 'Analyze',
        'widget': DnaIcons.analyze(size: 28, color: AppTheme.primaryBlue),
        'description':
            'Your DNA is analyzed instantly in your browser. Nothing is sent to any server.',
      },
      {
        'number': '3',
        'title': 'Report',
        'widget': DnaIcons.report(size: 28, color: AppTheme.primaryBlue),
        'description':
            'View your personalized health insights with actionable recommendations.',
      },
    ];

    return Column(
      children: [
        Text(
          'How It Works',
          style: GoogleFonts.inter(
            fontSize: isWide ? 32 : 24,
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryNavy,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Three simple steps to your health insights',
          style: GoogleFonts.inter(
            fontSize: 16,
            color: AppTheme.textSecondary,
          ),
        ),
        const SizedBox(height: 40),
        isWide
            ? Row(
                children: steps.asMap().entries.map((entry) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: entry.key == 0 ? 0 : 12,
                        right: entry.key == 2 ? 0 : 12,
                      ),
                      child: _buildStepCard(entry.value, entry.key),
                    ),
                  );
                }).toList(),
              )
            : Column(
                children: steps.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildStepCard(entry.value, entry.key),
                  );
                }).toList(),
              ),
      ],
    );
  }

  Widget _buildStepCard(Map<String, dynamic> step, int index) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.accentLight,
              border: Border.all(color: AppTheme.primaryBlue.withAlpha(30)),
            ),
            child: Center(child: step['widget'] as Widget),
          ),
          const SizedBox(height: 20),
          Text(
            'Step ${step['number']}',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.accentCyan,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            step['title'] as String,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryNavy,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            step['description'] as String,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppTheme.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: (400 + index * 200).ms, duration: 600.ms)
        .slideY(begin: 0.08, end: 0);
  }

  Widget _buildHealthCategoriesSection(bool isMobile) {
    final crossAxisCount = isMobile ? 2 : 4;

    return Column(
      children: [
        Text(
          'Health Categories Analyzed',
          style: GoogleFonts.inter(
            fontSize: isMobile ? 24 : 32,
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryNavy,
          ),
        ),
        const SizedBox(height: 36),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: isMobile ? 2.2 : 2.5,
          ),
          itemCount: AppConstants.categories.length,
          itemBuilder: (context, index) {
            final cat = AppConstants.categories[index];
            final icon = AppConstants.categoryIcons[cat] ?? '\u{1F4CB}';
            final isBeta = AppConstants.betaCategories.contains(cat);
            final displayName = isBeta
                ? cat.replaceAll(' \u{1F9EA}\u{03B2}', '')
                : cat;

            return Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isBeta
                      ? AppTheme.accentCyan.withAlpha(40)
                      : AppTheme.borderColor,
                ),
                boxShadow: AppTheme.cardShadow,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(icon, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      displayName,
                      style: GoogleFonts.inter(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isBeta) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: AppTheme.accentCyan.withAlpha(20),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        '\u{03B2}',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.accentCyan,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            )
                .animate()
                .fadeIn(delay: (200 + index * 60).ms, duration: 400.ms);
          },
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppTheme.borderColor),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed('/privacy'),
                child: Text(
                  'Privacy Policy',
                  style: GoogleFonts.inter(
                    color: AppTheme.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '\u2022',
                style: TextStyle(color: AppTheme.textMuted),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed('/about'),
                child: Text(
                  'About',
                  style: GoogleFonts.inter(
                    color: AppTheme.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '\u00A9 2026 Raw DNA Health Analyses. For educational purposes only.',
            style: GoogleFonts.inter(
              color: AppTheme.textMuted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
