class GenotypeUtils {
  /// Normalize a genotype by sorting alleles alphabetically.
  /// GA -> AG, TC -> CT, etc.
  static String normalize(String genotype) {
    if (genotype.length != 2) return genotype.toUpperCase();
    final g = genotype.toUpperCase();
    final chars = g.split('')..sort();
    return chars.join();
  }

  /// Get the reverse complement of a genotype.
  /// AG -> TC, CT -> AG, etc.
  static String reverseComplement(String genotype) {
    return genotype.split('').map(_complement).toList().reversed.join();
  }

  static String _complement(String base) {
    switch (base.toUpperCase()) {
      case 'A': return 'T';
      case 'T': return 'A';
      case 'C': return 'G';
      case 'G': return 'C';
      default: return base;
    }
  }

  /// Try to match a genotype against a set of known genotypes.
  /// Tries: direct, normalized, reverse complement, normalized reverse complement.
  static String? findMatch(String userGenotype, Set<String> knownGenotypes) {
    final g = userGenotype.toUpperCase();

    // Direct match
    if (knownGenotypes.contains(g)) return g;

    // Normalized (sorted alleles)
    final normalized = normalize(g);
    if (knownGenotypes.contains(normalized)) return normalized;

    // Reverse complement
    final rc = reverseComplement(g);
    if (knownGenotypes.contains(rc)) return rc;

    // Normalized reverse complement
    final normalizedRc = normalize(rc);
    if (knownGenotypes.contains(normalizedRc)) return normalizedRc;

    return null;
  }

  /// Check if a genotype is a no-call or indel
  static bool isValidSnp(String genotype) {
    if (genotype.isEmpty || genotype == '--' || genotype == '00') return false;
    if (genotype.contains('D') || genotype.contains('I')) return false;
    if (genotype.contains('-') || genotype.contains('0')) return false;
    return genotype.length == 2;
  }
}
