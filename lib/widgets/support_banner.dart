import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/theme.dart';

class SupportBanner extends StatelessWidget {
  const SupportBanner({super.key});

  static const String patreonUrl = 'https://www.patreon.com/RawDNAHealthAnalysys';

  Future<void> _openPatreon() async {
    final uri = Uri.parse(patreonUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF7FAFC), Color(0xFFEBF8FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.primaryBlue.withAlpha(30)),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite_rounded,
                  size: 18, color: Color(0xFFE53E3E)),
              const SizedBox(width: 8),
              Text(
                'Free & Open for Everyone',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryNavy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Raw DNA Health Analyses is completely free to use. '
            'We keep the lights on through ads and the generous support of our Patreon donors. '
            'If this tool helped you, consider supporting us so we can keep improving it.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppTheme.textSecondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: _openPatreon,
            icon: const Icon(Icons.favorite_rounded, size: 16),
            label: Text(
              'Support on Patreon',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF424D),
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small persistent floating Patreon button for results/detail screens
class PatreonFloatingButton extends StatelessWidget {
  const PatreonFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      heroTag: 'patreon',
      onPressed: () async {
        final uri = Uri.parse(SupportBanner.patreonUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      backgroundColor: const Color(0xFFFF424D),
      foregroundColor: Colors.white,
      tooltip: 'Support on Patreon',
      child: const Icon(Icons.favorite_rounded, size: 18),
    );
  }
}
