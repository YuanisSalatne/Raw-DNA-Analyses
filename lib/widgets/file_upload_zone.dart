import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../config/theme.dart';
import '../providers/analysis_provider.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/dna_icons.dart';

class FileUploadZone extends StatefulWidget {
  const FileUploadZone({super.key});

  @override
  State<FileUploadZone> createState() => _FileUploadZoneState();
}

class _FileUploadZoneState extends State<FileUploadZone> {
  bool _hovering = false;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['txt', 'csv', 'tsv', 'zip'],
      withData: true,
    );

    if (result != null && result.files.isNotEmpty && mounted) {
      final file = result.files.first;
      if (file.size > 30 * 1024 * 1024) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('File too large. Maximum 30MB.')),
          );
        }
        return;
      }
      if (mounted) {
        context.read<AnalysisProvider>().analyzeFile(file);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MouseRegion(
          onEnter: (_) => setState(() => _hovering = true),
          onExit: (_) => setState(() => _hovering = false),
          child: GestureDetector(
            onTap: _pickFile,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 560),
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 32),
              decoration: BoxDecoration(
                color: _hovering
                    ? AppTheme.accentLight
                    : AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _hovering
                      ? AppTheme.primaryBlue
                      : AppTheme.borderColor,
                  width: _hovering ? 2 : 1,
                ),
                boxShadow: _hovering ? AppTheme.softShadow : AppTheme.cardShadow,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DnaIcons.upload(
                    size: 48,
                    color: _hovering
                        ? AppTheme.primaryBlue
                        : AppTheme.textMuted,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Drop your DNA file here or click to upload',
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: _hovering
                          ? AppTheme.primaryNavy
                          : AppTheme.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Supports: 23andMe, AncestryDNA, MyHeritage, FTDNA',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '.txt, .csv files up to 30MB',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08),
        const SizedBox(height: 24),
        const AdBannerWidget(placement: 'bottom'),
      ],
    );
  }
}
