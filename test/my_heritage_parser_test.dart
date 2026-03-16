import 'package:flutter_test/flutter_test.dart';
import 'package:genome_insight/services/dna_parser_service.dart';

void main() {
  test('Parses MyHeritage file correctly', () {
    const csvContent = '''##fileformat=MyHeritage
##format=MHv1.0
##chip=GSA
##timestamp=2026-01-21 13:52:40 UTC
##reference=build37
#
# MyHeritage DNA raw data.
RSID,CHROMOSOME,POSITION,RESULT
"rs547237130","1","72526","AA"
"rs562180473","1","565703","AC"
''';
    final result = DnaParserService.parse(csvContent, 'test_myheritage.csv', csvContent.length);
    expect(result.fileInfo.detectedFormat, 'MyHeritage');
    expect(result.snps.length, 2);
    expect(result.snps['rs547237130'], 'AA');
    expect(result.snps['rs562180473'], 'AC');
  });
}
