import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/theme.dart';
import '../providers/analysis_provider.dart';
import '../models/snp_result.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/result_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/risk_filter_bar.dart';
import '../widgets/health_summary_chart.dart';
import '../services/pdf_export_service.dart';
import '../widgets/support_banner.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AnalysisProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: AppTheme.background,
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const PatreonFloatingButton(),
              const SizedBox(height: 12),
              FloatingActionButton.extended(
                heroTag: 'pdf',
                onPressed: () {
                  if (provider.fileInfo != null) {
                    PdfExportService.exportReport(
                      fileInfo: provider.fileInfo!,
                      results: provider.results,
                      riskCounts: provider.riskCounts,
                    );
                  }
                },
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
                elevation: 2,
                icon: const Icon(Icons.picture_as_pdf_rounded),
                label: Text('Export PDF',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 768;
              final horizontalPadding = isWide ? 60.0 : 16.0;

              final filtered = provider.filteredResults;

              return CustomScrollView(
                slivers: [
                  // Top Ad Banner
                  SliverToBoxAdapter(
                    child: _padded(
                      horizontalPadding,
                      const Column(
                        children: [
                          SizedBox(height: 12),
                          AdBannerWidget(placement: 'top'),
                        ],
                      ),
                    ),
                  ),

                  // Header
                  SliverToBoxAdapter(
                    child: _padded(
                      horizontalPadding,
                      _buildHeader(context, provider, isWide),
                    ),
                  ),

                  // Stat Cards Row
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: SizedBox(
                        height: 120,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding),
                          children: [
                            StatCard(
                              label: 'Total Markers',
                              value: '${provider.results.length}',
                              color: AppTheme.primaryBlue,
                              icon: Icons.analytics_rounded,
                              index: 0,
                            ),
                            const SizedBox(width: 12),
                            StatCard(
                              label: 'Elevated',
                              value:
                                  '${provider.riskCounts['elevated'] ?? 0}',
                              color: AppTheme.danger,
                              icon: Icons.warning_rounded,
                              index: 1,
                            ),
                            const SizedBox(width: 12),
                            StatCard(
                              label: 'Moderate',
                              value:
                                  '${provider.riskCounts['moderate'] ?? 0}',
                              color: AppTheme.warning,
                              icon: Icons.info_rounded,
                              index: 2,
                            ),
                            const SizedBox(width: 12),
                            StatCard(
                              label: 'Normal/Low',
                              value:
                                  '${(provider.riskCounts['normal'] ?? 0) + (provider.riskCounts['low'] ?? 0)}',
                              color: AppTheme.success,
                              icon: Icons.check_circle_rounded,
                              index: 3,
                            ),
                            const SizedBox(width: 12),
                            StatCard(
                              label: 'Info',
                              value: '${provider.riskCounts['info'] ?? 0}',
                              color: AppTheme.primaryBlue,
                              icon: Icons.lightbulb_rounded,
                              index: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Category Filter Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CategoryFilterBar(
                        selected: provider.selectedCategory,
                        onSelected: (cat) {
                          provider.setFilter(cat, provider.selectedRisk);
                        },
                      ),
                    ),
                  ),

                  // Risk Filter Bar
                  SliverToBoxAdapter(
                    child: _padded(
                      horizontalPadding,
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: RiskFilterBar(
                          selected: provider.selectedRisk,
                          onSelected: (risk) {
                            provider.setFilter(
                                provider.selectedCategory, risk);
                          },
                        ),
                      ),
                    ),
                  ),

                  // Ad between filters and chart
                  SliverToBoxAdapter(
                    child: _padded(
                      horizontalPadding,
                      const Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: AdBannerWidget(placement: 'inline'),
                      ),
                    ),
                  ),

                  // Health Summary Chart
                  SliverToBoxAdapter(
                    child: _padded(
                      horizontalPadding,
                      Padding(
                        padding: const EdgeInsets.only(bottom: 28),
                        child: HealthSummaryChart(
                          riskCounts: provider.riskCounts,
                        ),
                      ),
                    ),
                  ),

                  // Results List
                  if (filtered.isEmpty)
                    SliverToBoxAdapter(
                      child: _padded(
                        horizontalPadding,
                        _buildEmptyState(),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return Center(
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxWidth: 1200),
                                child: _buildListItem(
                                    context, filtered, index),
                              ),
                            );
                          },
                          childCount:
                              _calculateTotalItemCount(filtered.length),
                        ),
                      ),
                    ),

                  // Support banner, Bottom Ad & Disclaimer
                  SliverToBoxAdapter(
                    child: _padded(
                      horizontalPadding,
                      const Column(
                        children: [
                          SizedBox(height: 24),
                          SupportBanner(),
                          SizedBox(height: 16),
                          AdBannerWidget(placement: 'bottom'),
                          DisclaimerBanner(),
                          SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _padded(double horizontal, Widget child) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: child,
        ),
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, AnalysisProvider provider, bool isWide) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Patreon link left, buttons right
          Row(
            children: [
              _buildPatreonLink(),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  if (provider.fileInfo != null) {
                    PdfExportService.exportReport(
                      fileInfo: provider.fileInfo!,
                      results: provider.results,
                      riskCounts: provider.riskCounts,
                    );
                  }
                },
                icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                label: Text(
                  'PDF',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: () {
                  provider.reset();
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/', (route) => false);
                },
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(
                  'New Analysis',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.cardBackground,
                  foregroundColor: AppTheme.primaryNavy,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: AppTheme.borderColor),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Title
          Text(
            'Your Health Report',
            style: GoogleFonts.inter(
              fontSize: isWide ? 32 : 24,
              fontWeight: FontWeight.w800,
              color: AppTheme.primaryNavy,
            ),
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 6),
          Text(
            '${provider.fileInfo?.fileName ?? "DNA File"} \u2022 ${provider.results.length} markers analyzed',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatreonLink() {
    return InkWell(
      onTap: () async {
        final uri = Uri.parse(SupportBanner.patreonUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFFF424D).withAlpha(12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFFF424D).withAlpha(40)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite_rounded,
                size: 16, color: Color(0xFFFF424D)),
            const SizedBox(width: 6),
            Text(
              'Support on Patreon',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFFF424D),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.search_off_rounded,
                size: 48, color: AppTheme.textMuted),
            const SizedBox(height: 16),
            Text(
              'No results match your filters',
              style: GoogleFonts.inter(
                fontSize: 18,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _calculateTotalItemCount(int resultCount) {
    if (resultCount == 0) return 0;
    int adCount = resultCount ~/ 4;
    return resultCount + adCount;
  }

  Widget _buildListItem(
      BuildContext context, List<SnpResult> results, int index) {
    int resultsSeen = 0;
    int pos = 0;

    while (pos < index) {
      resultsSeen++;
      pos++;

      if (resultsSeen > 0 && resultsSeen % 4 == 0) {
        if (pos == index) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: AdBannerWidget(placement: 'inline'),
          );
        }
        pos++;
      }
    }

    if (resultsSeen >= results.length) {
      return const SizedBox.shrink();
    }

    final result = results[resultsSeen];
    return ResultCard(
      result: result,
      onTap: () {
        Navigator.of(context).pushNamed('/snp-detail', arguments: result);
      },
      index: index % 10,
    );
  }
}
