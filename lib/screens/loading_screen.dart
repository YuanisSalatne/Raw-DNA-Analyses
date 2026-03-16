import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import '../providers/analysis_provider.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/dna_icons.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AnalysisProvider>(context, listen: false);
      provider.addListener(_onStateChange);
    });
  }

  void _onStateChange() {
    if (!mounted || _navigated) return;
    final provider = Provider.of<AnalysisProvider>(context, listen: false);
    if (provider.state == AnalysisState.complete) {
      _navigated = true;
      Navigator.of(context).pushNamedAndRemoveUntil('/results', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Consumer<AnalysisProvider>(
        builder: (context, provider, _) {
          if (provider.state == AnalysisState.error) {
            return _buildErrorView(provider);
          }
          return _buildLoadingView(provider);
        },
      ),
    );
  }

  Widget _buildLoadingView(AnalysisProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DnaIcons.helix(size: 64, color: AppTheme.primaryBlue)
                  .animate(onPlay: (controller) => controller.repeat())
                  .rotate(
                    duration: 2500.ms,
                    begin: 0,
                    end: 1,
                    curve: Curves.linear,
                  ),
              const SizedBox(height: 40),

              Text(
                'Analyzing Your DNA',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryNavy,
                ),
              ).animate().fadeIn(duration: 500.ms),
              const SizedBox(height: 28),

              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  height: 6,
                  child: LinearProgressIndicator(
                    value: provider.progress,
                    backgroundColor: AppTheme.surfaceLight,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Text(
                '${(provider.progress * 100).toInt()}%',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryBlue,
                ),
              ),
              const SizedBox(height: 24),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  provider.progressMessage,
                  key: ValueKey<String>(provider.progressMessage),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              if (provider.fileInfo != null)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.cardBackground,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.borderColor),
                    boxShadow: AppTheme.cardShadow,
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow('File', provider.fileInfo!.fileName),
                      const SizedBox(height: 12),
                      _buildInfoRow('Format', provider.fileInfo!.detectedFormat),
                      const SizedBox(height: 12),
                      _buildInfoRow(
                          'Size', provider.fileInfo!.fileSizeFormatted),
                    ],
                  ),
                ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
              const SizedBox(height: 24),
              const AdBannerWidget(placement: 'inline'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: AppTheme.textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 13,
              color: AppTheme.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorView(AnalysisProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 64,
                color: AppTheme.danger,
              ),
              const SizedBox(height: 24),
              Text(
                'Analysis Error',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.danger,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.dangerLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.danger.withAlpha(40)),
                ),
                child: Text(
                  provider.errorMessage ??
                      'An unexpected error occurred while analyzing your DNA file.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    provider.reset();
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil('/', (route) => false);
                  },
                  icon: const Icon(Icons.arrow_back_rounded, size: 20),
                  label: Text(
                    'Try Again',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
