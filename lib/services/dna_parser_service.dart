import '../models/dna_file_info.dart';
import '../utils/genotype_utils.dart';

enum DnaFormat { twentyThreeAndMe, ancestryDna, myHeritage, ftdna, unknown }

class DnaParseResult {
  final Map<String, String> snps;
  final DnaFileInfo fileInfo;

  const DnaParseResult({required this.snps, required this.fileInfo});
}

class DnaParserService {
  /// Parse a raw DNA file and return SNP data + metadata.
  /// Works 100% client-side with no network requests.
  static DnaParseResult parse(String content, String fileName, int fileSize) {
    // Strip BOM (byte order mark) if present
    if (content.startsWith('\uFEFF')) {
      content = content.substring(1);
    }

    // Normalize line endings: \r\n -> \n, standalone \r -> \n
    content = content.replaceAll('\r\n', '\n').replaceAll('\r', '\n');

    final lines = content.split('\n');
    final format = _detectFormat(lines);
    final snps = <String, String>{};

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      if (trimmed.startsWith('#')) continue;
      if (_isHeaderLine(trimmed)) continue;

      // Try the detected format first
      var parsed = _parseLine(trimmed, format);

      // If detected format fails, try all formats as fallback
      if (parsed == null && format != DnaFormat.unknown) {
        parsed = _tryAllFormats(trimmed);
      }

      if (parsed == null) continue;

      final rsid = parsed.$1;
      final genotype = parsed.$2;

      if (!rsid.startsWith('rs')) continue;
      if (!GenotypeUtils.isValidSnp(genotype)) continue;

      snps[rsid] = GenotypeUtils.normalize(genotype);
    }

    final formatName = _formatName(format);
    final info = DnaFileInfo(
      fileName: fileName,
      fileSize: fileSize,
      detectedFormat: formatName,
      totalSnpsParsed: snps.length,
      healthMarkersFound: 0,
      analysisDate: DateTime.now(),
    );

    return DnaParseResult(snps: snps, fileInfo: info);
  }

  /// Check if a line is a header/column-name line (not data).
  static bool _isHeaderLine(String line) {
    final lower = line.toLowerCase().replaceAll('"', '').trim();
    // Common header patterns from all DNA services
    if (lower.startsWith('rsid')) return true;
    if (lower.startsWith('# rsid')) return true;
    if (lower.contains('chromosome') && lower.contains('position')) return true;
    if (lower.contains('allele1') && lower.contains('allele2')) return true;
    return false;
  }

  static DnaFormat _detectFormat(List<String> lines) {
    // First: check for explicit format headers (e.g. ##fileformat=MyHeritage)
    for (final line in lines.take(20)) {
      final trimmed = line.trim().toLowerCase();
      if (trimmed.startsWith('##fileformat=myheritage') ||
          trimmed.startsWith('##format=mh')) {
        return DnaFormat.myHeritage;
      }
      if (trimmed.contains('ancestrydna')) {
        return DnaFormat.ancestryDna;
      }
      if (trimmed.contains('23andme')) {
        return DnaFormat.twentyThreeAndMe;
      }
      if (trimmed.contains('ftdna') ||
          trimmed.contains('family tree dna')) {
        return DnaFormat.ftdna;
      }
    }

    // Second: detect from data line structure (check more lines)
    final sampleLines = lines.take(50).toList();

    for (final line in sampleLines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
      if (_isHeaderLine(trimmed)) continue;

      // MyHeritage: quoted CSV "rs...","1","72526","AA"
      if (trimmed.startsWith('"') && trimmed.contains('","')) {
        return DnaFormat.myHeritage;
      }

      // 23andMe: tab-separated with 4 columns
      if (trimmed.contains('\t')) {
        final tabParts = trimmed.split('\t');
        if (tabParts.length == 4) {
          return DnaFormat.twentyThreeAndMe;
        }
      }

      // AncestryDNA: rsid,chromosome,position,allele1,allele2 (5 columns)
      final commaParts = trimmed.split(',');
      if (commaParts.length == 5 &&
          commaParts[3].trim().length == 1 &&
          commaParts[4].trim().length == 1) {
        return DnaFormat.ancestryDna;
      }

      // FTDNA: CSV with 4 columns, no quotes
      if (commaParts.length == 4 && !trimmed.startsWith('"')) {
        return DnaFormat.ftdna;
      }
    }

    return DnaFormat.unknown;
  }

  static (String, String)? _parseLine(String line, DnaFormat format) {
    try {
      switch (format) {
        case DnaFormat.myHeritage:
          return _parseMyHeritage(line);
        case DnaFormat.twentyThreeAndMe:
          return _parse23andMe(line);
        case DnaFormat.ancestryDna:
          return _parseAncestry(line);
        case DnaFormat.ftdna:
          return _parseFtdna(line);
        case DnaFormat.unknown:
          return _tryAllFormats(line);
      }
    } catch (_) {
      return null;
    }
  }

  static (String, String)? _parseMyHeritage(String line) {
    // "rs547237130","1","72526","AA"
    // Also handle unquoted variant: rs547237130,1,72526,AA
    final stripped = line.replaceAll('"', '');
    final parts = stripped.split(',');
    if (parts.length < 4) return null;
    final rsid = parts[0].trim().toLowerCase();
    final genotype = parts[3].trim().toUpperCase();
    if (rsid.isEmpty || genotype.isEmpty) return null;
    return (rsid, genotype);
  }

  static (String, String)? _parse23andMe(String line) {
    // rs547237130\t1\t72526\tAA
    final parts = line.split('\t');
    if (parts.length < 4) return null;
    final rsid = parts[0].trim().toLowerCase();
    final genotype = parts[3].trim().toUpperCase();
    return (rsid, genotype);
  }

  static (String, String)? _parseAncestry(String line) {
    // rs547237130,1,72526,A,A
    final parts = line.split(',');
    if (parts.length < 5) return null;
    final rsid = parts[0].trim().toLowerCase();
    final allele1 = parts[3].trim().toUpperCase();
    final allele2 = parts[4].trim().toUpperCase();
    final genotype = allele1 + allele2;
    return (rsid, genotype);
  }

  static (String, String)? _parseFtdna(String line) {
    // rs547237130,1,72526,AA (or with quotes)
    final stripped = line.replaceAll('"', '');
    final parts = stripped.split(',');
    if (parts.length < 4) return null;
    final rsid = parts[0].trim().toLowerCase();
    final genotype = parts[3].trim().toUpperCase();
    return (rsid, genotype);
  }

  static (String, String)? _tryAllFormats(String line) {
    // Try each format in order of specificity

    // Tab-separated (23andMe)
    if (line.contains('\t')) {
      var result = _parse23andMe(line);
      if (result != null && result.$1.startsWith('rs')) return result;
    }

    // Quoted CSV (MyHeritage)
    if (line.contains('"')) {
      var result = _parseMyHeritage(line);
      if (result != null && result.$1.startsWith('rs')) return result;
    }

    // 5-column CSV (AncestryDNA)
    final parts = line.replaceAll('"', '').split(',');
    if (parts.length == 5) {
      var result = _parseAncestry(line.replaceAll('"', ''));
      if (result != null && result.$1.startsWith('rs')) return result;
    }

    // 4-column CSV (FTDNA / generic)
    if (parts.length >= 4) {
      var result = _parseFtdna(line);
      if (result != null && result.$1.startsWith('rs')) return result;
    }

    return null;
  }

  static String _formatName(DnaFormat format) {
    switch (format) {
      case DnaFormat.twentyThreeAndMe:
        return '23andMe';
      case DnaFormat.ancestryDna:
        return 'AncestryDNA';
      case DnaFormat.myHeritage:
        return 'MyHeritage';
      case DnaFormat.ftdna:
        return 'FTDNA';
      case DnaFormat.unknown:
        return 'Unknown';
    }
  }
}
