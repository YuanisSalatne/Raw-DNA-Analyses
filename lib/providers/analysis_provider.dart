import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

import '../models/dna_file_info.dart';
import '../models/snp_result.dart';
import '../services/analysis_service.dart';
import '../services/dna_parser_service.dart';
import '../utils/analytics_utils.dart';

enum AnalysisState { idle, parsing, analyzing, complete, error }

class AnalysisProvider extends ChangeNotifier {
  AnalysisState _state = AnalysisState.idle;
  DnaFileInfo? _fileInfo;
  List<SnpResult> _results = [];
  String? _errorMessage;
  double _progress = 0.0;
  String _progressMessage = '';
  String _selectedCategory = 'all';
  String _selectedRisk = 'all';

  AnalysisState get state => _state;
  DnaFileInfo? get fileInfo => _fileInfo;
  List<SnpResult> get results => _results;
  String? get errorMessage => _errorMessage;
  double get progress => _progress;
  String get progressMessage => _progressMessage;
  String get selectedCategory => _selectedCategory;
  String get selectedRisk => _selectedRisk;

  List<SnpResult> get filteredResults {
    return _results.where((r) {
      final catMatch =
          _selectedCategory == 'all' || r.category == _selectedCategory;
      final riskMatch =
          _selectedRisk == 'all' || r.riskLevel == _selectedRisk;
      return catMatch && riskMatch;
    }).toList();
  }

  Map<String, int> get riskCounts {
    final counts = <String, int>{
      'elevated': 0,
      'moderate': 0,
      'normal': 0,
      'low': 0,
      'info': 0,
    };
    for (final r in _results) {
      counts[r.riskLevel] = (counts[r.riskLevel] ?? 0) + 1;
    }
    return counts;
  }

  Map<String, int> get categoryCounts {
    final counts = <String, int>{};
    for (final r in _results) {
      counts[r.category] = (counts[r.category] ?? 0) + 1;
    }
    return counts;
  }

  Future<void> analyzeFile(PlatformFile file) async {
    try {
      // Parsing phase
      _state = AnalysisState.parsing;
      _progress = 0.1;
      _progressMessage = 'Reading file...';
      _errorMessage = null;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 200));

      final bytes = file.bytes;
      if (bytes == null) {
        throw Exception('Could not read file. Please try again.');
      }

      _progress = 0.2;
      _progressMessage = 'Parsing SNP data...';
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 200));

      final content = utf8.decode(bytes, allowMalformed: true);
      final parseResult = DnaParserService.parse(
        content,
        file.name,
        file.size,
      );

      if (parseResult.snps.isEmpty) {
        throw Exception(
            'No valid SNP data found. Make sure you uploaded a raw DNA data file '
            'from 23andMe, AncestryDNA, MyHeritage, or FTDNA.');
      }

      _progress = 0.4;
      _progressMessage = 'Cross-referencing health database...';
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 300));

      // Analyzing phase
      _state = AnalysisState.analyzing;
      _progress = 0.5;
      _progressMessage = 'Analyzing cardiovascular markers...';
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 200));

      _progress = 0.6;
      _progressMessage = 'Checking pharmacogenomics...';
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 200));

      _progress = 0.7;
      _progressMessage = 'Evaluating cancer risk markers...';
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 200));

      final analysisResult = AnalysisService.analyze(parseResult.snps);

      _progress = 0.9;
      _progressMessage = 'Generating health report...';
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 300));

      _results = analysisResult.results;
      _fileInfo = DnaFileInfo(
        fileName: parseResult.fileInfo.fileName,
        fileSize: parseResult.fileInfo.fileSize,
        detectedFormat: parseResult.fileInfo.detectedFormat,
        totalSnpsParsed: parseResult.fileInfo.totalSnpsParsed,
        healthMarkersFound: analysisResult.totalMarkersFound,
        analysisDate: DateTime.now(),
      );

      _progress = 1.0;
      _progressMessage = 'Complete!';
      _state = AnalysisState.complete;
      notifyListeners();

      // Track analytics
      AnalyticsUtils.trackFileUpload(
        _fileInfo!.detectedFormat,
        _fileInfo!.totalSnpsParsed,
      );
      AnalyticsUtils.trackAnalysisComplete(
        analysisResult.totalMarkersFound,
        analysisResult.riskCounts['elevated'] ?? 0,
        analysisResult.riskCounts['moderate'] ?? 0,
      );
    } catch (e) {
      _state = AnalysisState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _progress = 0.0;
      notifyListeners();
    }
  }

  void setFilter(String category, String risk) {
    _selectedCategory = category;
    _selectedRisk = risk;
    notifyListeners();
  }

  void reset() {
    _state = AnalysisState.idle;
    _fileInfo = null;
    _results = [];
    _errorMessage = null;
    _progress = 0.0;
    _progressMessage = '';
    _selectedCategory = 'all';
    _selectedRisk = 'all';
    notifyListeners();
  }
}
