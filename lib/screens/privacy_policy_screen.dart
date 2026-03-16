import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/disclaimer_banner.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          'Privacy Policy',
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

                      Text(
                        'Privacy Policy',
                        style: GoogleFonts.inter(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primaryNavy,
                        ),
                      ).animate().fadeIn(duration: 400.ms),
                      const SizedBox(height: 8),
                      Text(
                        'Last updated: March 14, 2026',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: AppTheme.textMuted,
                        ),
                      ),
                      const SizedBox(height: 32),

                      _buildSection(
                        'Your DNA Data Stays Private',
                        'Raw DNA Health Analyses is designed with privacy as the core principle. '
                            'Your raw DNA data never leaves your browser. All genetic analysis '
                            'is performed entirely client-side using JavaScript and WebAssembly '
                            'technology. No DNA data is transmitted to, processed by, or stored on '
                            'any external server at any time.',
                      ).animate().fadeIn(delay: 100.ms, duration: 400.ms),

                      _buildSection(
                        'No Data Upload',
                        'We do not upload your DNA data to any server. There is no database '
                            'containing your genetic information. When you close your browser tab '
                            'or navigate away from Raw DNA Health Analyses, your DNA data is completely '
                            'removed from memory. We cannot recover, access, or share your '
                            'genetic data because we never have access to it in the first place.',
                      ).animate().fadeIn(delay: 200.ms, duration: 400.ms),

                      _buildSection(
                        'Client-Side Processing',
                        'All DNA file parsing, SNP analysis, and health report generation '
                            'occurs entirely within your web browser. The application uses '
                            'Dart compiled to JavaScript to perform the analysis locally '
                            'on your device. This means:\n\n'
                            '\u2022 Your DNA file is read directly by your browser\n'
                            '\u2022 SNP matching is performed in your browser\'s memory\n'
                            '\u2022 Health reports are generated on your device\n'
                            '\u2022 No genetic data is sent over the internet\n'
                            '\u2022 No genetic data is stored in cookies or local storage',
                      ).animate().fadeIn(delay: 300.ms, duration: 400.ms),

                      _buildSection(
                        'Google AdSense',
                        'Raw DNA Health Analyses uses Google AdSense to display advertisements. '
                            'Google AdSense uses cookies and similar technologies to serve ads '
                            'based on your prior visits to this website and other websites. '
                            'You may opt out of personalized advertising by visiting Google\'s '
                            'Ad Settings (https://adssettings.google.com).\n\n'
                            'Important: AdSense cookies do not have access to your DNA data. '
                            'Your genetic information remains isolated in your browser\'s memory '
                            'and is not accessible to any advertising scripts.',
                      ),

                      _buildSection(
                        'Google Analytics',
                        'We use Google Analytics to understand how visitors interact with '
                            'Raw DNA Health Analyses. Google Analytics collects information such as:\n\n'
                            '\u2022 Pages visited and time spent on each page\n'
                            '\u2022 Browser type and device information\n'
                            '\u2022 Geographic region (country/city level)\n'
                            '\u2022 Referral source\n\n'
                            'Google Analytics does NOT collect or have access to any of your '
                            'DNA data, genotype information, or health report results.',
                      ),

                      _buildSection(
                        'Affiliate Links',
                        'Raw DNA Health Analyses may display affiliate links to third-party products '
                            'and services. When you click on an affiliate link, the third-party '
                            'website may use cookies to track the referral. Your genetic '
                            'information is never shared with any affiliate partners.',
                      ),

                      _buildSection(
                        'Your Rights Under GDPR',
                        'If you are a resident of the European Economic Area, you have rights '
                            'under the GDPR including the right to access, rectify, erase, '
                            'restrict processing, data portability, and object to processing of '
                            'your personal data.\n\n'
                            'Since Raw DNA Health Analyses does not store your DNA data on any server, most '
                            'of these rights are automatically fulfilled by our privacy-first '
                            'architecture.',
                      ),

                      _buildSection(
                        'Your Rights Under CCPA',
                        'If you are a California resident, you have rights under the CCPA '
                            'including the right to know, delete, opt-out, and non-discrimination.\n\n'
                            'Raw DNA Health Analyses does not sell your personal information. Your DNA data '
                            'is never collected, stored, or transmitted.',
                      ),

                      _buildSection(
                        'Genetic Information & GINA',
                        'The Genetic Information Nondiscrimination Act (GINA) is a U.S. federal law '
                            'that prohibits discrimination based on genetic information in health insurance '
                            'and employment. Your genetic information is protected under GINA.\n\n'
                            'Raw DNA Health Analyses does not share, sell, or transmit any genetic data. '
                            'Since all analysis is performed client-side in your browser, no genetic '
                            'information is ever accessible to us or any third party.\n\n'
                            'Important: GINA does not cover life insurance, disability insurance, or '
                            'long-term care insurance. Consult a legal professional if you have concerns '
                            'about genetic discrimination.',
                      ),

                      _buildSection(
                        'Not a Medical Device',
                        'Raw DNA Health Analyses is NOT a medical device and has NOT been evaluated, '
                            'cleared, or approved by the FDA (U.S. Food and Drug Administration) or any '
                            'other regulatory body. It is not intended to diagnose, treat, cure, or prevent '
                            'any disease or health condition.\n\n'
                            'The results provided by this tool should never be used as a substitute for '
                            'professional medical advice, diagnosis, or treatment. Always seek the advice '
                            'of a qualified healthcare provider with any questions you may have regarding '
                            'a medical condition.',
                      ),

                      _buildSection(
                        'Contact Us',
                        'If you have questions about this Privacy Policy, please contact us at:\n\n'
                            'privacy@rawdnahealthanalyses.com\n\n'
                            'We aim to respond to all data-related requests within 30 days.',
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
      padding: const EdgeInsets.only(bottom: 24),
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
}
