import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config/constants.dart';

class RiskBadge extends StatelessWidget {
  final String riskLevel;
  final double fontSize;

  const RiskBadge({
    super.key,
    required this.riskLevel,
    this.fontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppConstants.riskColors[riskLevel] ?? const Color(0xFFA0AEC0);
    final label = riskLevel[0].toUpperCase() + riskLevel.substring(1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
