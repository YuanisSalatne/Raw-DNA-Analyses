import 'package:flutter_test/flutter_test.dart';
import 'package:genome_insight/services/dna_parser_service.dart';
import 'package:genome_insight/services/analysis_service.dart';
import 'package:genome_insight/utils/genotype_utils.dart';

void main() {
  group('GenotypeUtils', () {
    test('normalize sorts alleles alphabetically', () {
      expect(GenotypeUtils.normalize('GA'), 'AG');
      expect(GenotypeUtils.normalize('TC'), 'CT');
      expect(GenotypeUtils.normalize('AA'), 'AA');
      expect(GenotypeUtils.normalize('CT'), 'CT');
    });

    test('reverseComplement returns correct complement', () {
      expect(GenotypeUtils.reverseComplement('AG'), 'CT');
      expect(GenotypeUtils.reverseComplement('CT'), 'AG');
      expect(GenotypeUtils.reverseComplement('AA'), 'TT');
    });
  });

  group('DnaParserService', () {
    test('parses 23andMe format', () {
      const content = '# rsid\tchromosome\tposition\tgenotype\n'
          'rs1801133\t1\t11856378\tCT\n'
          'rs429358\t19\t45411941\tTT\n'
          'rs7903146\t10\t114758349\tCC';
      final result = DnaParserService.parse(content, 'test.txt', content.length);
      expect(result.fileInfo.detectedFormat, '23andMe');
      expect(result.snps['rs1801133'], 'CT');
      expect(result.snps['rs429358'], 'TT');
    });

    test('parses AncestryDNA format', () {
      const content = '#rsid,chromosome,position,allele1,allele2\n'
          'rs1801133,1,11856378,C,T\n'
          'rs429358,19,45411941,T,T';
      final result = DnaParserService.parse(content, 'test.txt', content.length);
      expect(result.fileInfo.detectedFormat, 'AncestryDNA');
      expect(result.snps['rs1801133'], 'CT');
    });

    test('parses MyHeritage format', () {
      const content = '"RSID","CHROMOSOME","POSITION","RESULT"\n'
          '"rs1801133","1","11856378","CT"\n'
          '"rs429358","19","45411941","TT"';
      final result = DnaParserService.parse(content, 'test.txt', content.length);
      expect(result.fileInfo.detectedFormat, 'MyHeritage');
      expect(result.snps['rs1801133'], 'CT');
    });
  });

  group('AnalysisService', () {
    test('finds matching SNPs from database', () {
      final userSnps = {
        'rs1801133': 'CT',
        'rs429358': 'TT',
        'rs7903146': 'CT',
      };
      final result = AnalysisService.analyze(userSnps);
      expect(result.results.isNotEmpty, true);
      expect(result.totalMarkersFound, greaterThan(0));
    });
  });
}
