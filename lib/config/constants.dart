import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Raw DNA Health Analyses';
  static const String appTagline =
      'Upload your raw DNA file. Get free, private health insights.';
  static const String appUrl = 'https://rawdnahealthanalyses.com';
  static const String contactEmail = 'support@rawdnahealthanalyses.com';
  static const String githubUrl =
      'https://github.com/rawdnahealthanalyses/raw-dna-health-analyses';
  static const String snpediaBaseUrl = 'https://www.snpedia.com/index.php/';

  static const List<String> supportedFormats = [
    '23andMe',
    'AncestryDNA',
    'MyHeritage',
    'FTDNA',
  ];

  static const List<String> categories = [
    'Cardiovascular',
    'Cancer Risk',
    'Autoimmune & Inflammatory',
    'Metabolism & Nutrition',
    'Pharmacogenomics',
    'Mental Health & Neurology',
    'Eye Health & Vision',
    'Skin & Appearance',
    'Musculoskeletal',
    'Endocrine & Hormones',
    'Respiratory',
    'Longevity & Aging',
    'Blood & Clotting',
    'Immune System',
    'Kidney & Liver',
    'Digestive Health',
    'Cognitive Profile \u{1F9EA}\u{03B2}',
    'Sleep & Circadian \u{1F9EA}\u{03B2}',
    'Health Risks \u{1F9EA}\u{03B2}',
  ];

  static const List<String> betaCategories = [
    'Cognitive Profile \u{1F9EA}\u{03B2}',
    'Sleep & Circadian \u{1F9EA}\u{03B2}',
    'Health Risks \u{1F9EA}\u{03B2}',
  ];

  static const Map<String, String> categoryIcons = {
    'Cardiovascular': '\u2764\uFE0F',
    'Cancer Risk': '\u{1F52C}',
    'Autoimmune & Inflammatory': '\u{1F6E1}\uFE0F',
    'Metabolism & Nutrition': '\u26A1',
    'Pharmacogenomics': '\u{1F48A}',
    'Mental Health & Neurology': '\u{1F9E0}',
    'Eye Health & Vision': '\u{1F441}\uFE0F',
    'Skin & Appearance': '\u{1F9EC}',
    'Musculoskeletal': '\u{1F9B4}',
    'Endocrine & Hormones': '\u2696\uFE0F',
    'Respiratory': '\u{1FAC1}',
    'Longevity & Aging': '\u231B',
    'Blood & Clotting': '\u{1FA78}',
    'Immune System': '\u{1F9EA}',
    'Kidney & Liver': '\u{1FAC0}',
    'Digestive Health': '\u{1F3E5}',
    'Cognitive Profile \u{1F9EA}\u{03B2}': '\u{1F9E0}',
    'Sleep & Circadian \u{1F9EA}\u{03B2}': '\u{1F319}',
    'Health Risks \u{1F9EA}\u{03B2}': '\u26A0\uFE0F',
  };

  static const Map<String, Color> riskColors = {
    'elevated': Color(0xFFC53030),
    'moderate': Color(0xFFDD6B20),
    'normal': Color(0xFF2F855A),
    'low': Color(0xFF2F855A),
    'info': Color(0xFF2B6CB0),
  };

  static const String medicalDisclaimer =
      'IMPORTANT: This tool is NOT a medical device, diagnostic tool, or substitute for '
      'professional medical advice, diagnosis, or treatment. It is for informational and '
      'educational purposes only. Genetic variants indicate statistical predisposition based '
      'on population-level research, NOT certainty of any condition. Consumer genotyping services '
      'analyze only a small subset of your genome. A "normal" result does not guarantee absence '
      'of disease, and an "elevated risk" does not mean you will develop a condition. Genetic '
      'risk is influenced by many factors including environment, lifestyle, and gene interactions '
      'not captured here. Do NOT make any medical, dietary, or lifestyle decisions based solely '
      'on these results. Always consult a qualified healthcare professional or certified genetic '
      'counselor before acting on this information. This tool does not provide results protected '
      'under the Genetic Information Nondiscrimination Act (GINA).';
}
