class SnpResult {
  final String rsid;
  final String gene;
  final String category;
  final String trait;
  final String genotype;
  final String riskLevel;
  final int magnitude;
  final String summary;
  final String geneFunction;
  final String populationFrequency;
  final List<String> sourceUrls;
  final List<String> actionableRecommendations;
  final List<String> relatedSnps;
  final List<String> drugInteractions;

  const SnpResult({
    required this.rsid,
    required this.gene,
    required this.category,
    required this.trait,
    required this.genotype,
    required this.riskLevel,
    required this.magnitude,
    required this.summary,
    this.geneFunction = '',
    this.populationFrequency = '',
    this.sourceUrls = const [],
    this.actionableRecommendations = const [],
    this.relatedSnps = const [],
    this.drugInteractions = const [],
  });
}
