import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config/constants.dart';
import '../config/theme.dart';

class RiskFilterBar extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const RiskFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final risks = [
      ('all', 'All', AppTheme.textSecondary),
      ('elevated', 'Elevated', AppConstants.riskColors['elevated']!),
      ('moderate', 'Moderate', AppConstants.riskColors['moderate']!),
      ('normal', 'Normal', AppConstants.riskColors['normal']!),
      ('low', 'Low', AppConstants.riskColors['low']!),
      ('info', 'Info', AppConstants.riskColors['info']!),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: risks.map((r) {
        final isSelected = r.$1 == selected;
        return GestureDetector(
          onTap: () => onSelected(r.$1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? r.$3 : AppTheme.cardBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? r.$3 : AppTheme.borderColor,
              ),
              boxShadow: isSelected ? AppTheme.cardShadow : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (r.$1 != 'all') ...[
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : r.$3,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  r.$2,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: isSelected ? Colors.white : AppTheme.textSecondary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
