import '../data/snp_database.dart';
import '../models/snp_result.dart';
import '../utils/genotype_utils.dart';

class AnalysisResult {
  final List<SnpResult> results;
  final int totalMarkersFound;
  final Map<String, int> riskCounts;
  final Map<String, int> categoryCounts;

  const AnalysisResult({
    required this.results,
    required this.totalMarkersFound,
    required this.riskCounts,
    required this.categoryCounts,
  });
}

class AnalysisService {
  /// Cross-reference user SNPs against the health database.
  static AnalysisResult analyze(Map<String, String> userSnps) {
    final results = <SnpResult>[];
    final riskCounts = <String, int>{
      'elevated': 0,
      'moderate': 0,
      'normal': 0,
      'low': 0,
      'info': 0,
    };
    final categoryCounts = <String, int>{};

    for (final entry in SnpDatabase.entries) {
      final rsid = entry['rsid'] as String;
      final gene = entry['gene'] as String;
      final category = entry['category'] as String;
      final trait = entry['trait'] as String;
      final genotypes = entry['genotypes'] as Map<String, dynamic>;

      // Entry-level fields (shared across all genotypes)
      final geneFunction = (entry['geneFunction'] as String?) ?? '';
      final populationFrequency =
          (entry['populationFrequency'] as String?) ?? '';
      final sourceUrls =
          (entry['sourceUrls'] as List<dynamic>?)?.cast<String>() ?? const [];
      final relatedSnps =
          (entry['relatedSnps'] as List<dynamic>?)?.cast<String>() ?? const [];

      final userGenotype = userSnps[rsid];
      if (userGenotype == null) continue;

      // Try to match genotype (direct, normalized, reverse complement)
      final knownGenotypes = genotypes.keys.toSet();
      final matchedGenotype =
          GenotypeUtils.findMatch(userGenotype, knownGenotypes);

      if (matchedGenotype == null) continue;

      final genoData = genotypes[matchedGenotype] as Map<String, dynamic>;
      final riskLevel = genoData['riskLevel'] as String;
      final magnitude = genoData['magnitude'] as int;
      final summary = genoData['summary'] as String;

      // Genotype-specific fields
      final actionableRecommendations =
          (genoData['actionableRecommendations'] as List<dynamic>?)
              ?.cast<String>() ??
          const [];
      final drugInteractions =
          (genoData['drugInteractions'] as List<dynamic>?)?.cast<String>() ??
          const [];

      results.add(SnpResult(
        rsid: rsid,
        gene: gene,
        category: category,
        trait: trait,
        genotype: userGenotype,
        riskLevel: riskLevel,
        magnitude: magnitude,
        summary: summary,
        geneFunction: geneFunction,
        populationFrequency: populationFrequency,
        sourceUrls: sourceUrls,
        actionableRecommendations: actionableRecommendations,
        relatedSnps: relatedSnps,
        drugInteractions: drugInteractions,
      ));

      riskCounts[riskLevel] = (riskCounts[riskLevel] ?? 0) + 1;
      categoryCounts[category] = (categoryCounts[category] ?? 0) + 1;
    }

    // Sort by magnitude descending
    results.sort((a, b) => b.magnitude.compareTo(a.magnitude));

    return AnalysisResult(
      results: results,
      totalMarkersFound: results.length,
      riskCounts: riskCounts,
      categoryCounts: categoryCounts,
    );
  }
}
