import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config/ad_config.dart';
import '../config/theme.dart';

class AdBannerWidget extends StatelessWidget {
  final String placement;
  final String? adSlot;

  const AdBannerWidget({
    super.key,
    required this.placement,
    this.adSlot,
  });

  @override
  Widget build(BuildContext context) {
    final isInline = placement == 'inline';
    final height = isInline ? 250.0 : 90.0;
    final maxWidth = isInline ? 336.0 : 728.0;
    final slot = adSlot ??
        (isInline
            ? AdConfig.inlineAdSlot
            : placement == 'top'
                ? AdConfig.topBannerSlot
                : AdConfig.bottomBannerSlot);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        maxWidth: maxWidth,
        minHeight: height,
      ),
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.ads_click, color: AppTheme.textMuted, size: 22),
            const SizedBox(height: 8),
            Text(
              'AD PLACEMENT \u2014 GOOGLE ADSENSE',
              style: GoogleFonts.inter(
                color: AppTheme.textMuted,
                fontSize: 10,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'Slot: $slot',
              style: GoogleFonts.inter(
                color: AppTheme.textMuted.withAlpha(120),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
