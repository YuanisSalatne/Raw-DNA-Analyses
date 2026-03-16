import 'package:flutter/material.dart';

import 'config/theme.dart';
import 'models/snp_result.dart';
import 'screens/landing_screen.dart';
import 'screens/loading_screen.dart';
import 'screens/results_screen.dart';
import 'screens/privacy_policy_screen.dart';
import 'screens/about_screen.dart';
import 'screens/snp_detail_screen.dart';

class RawDnaHealthApp extends StatelessWidget {
  const RawDnaHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Raw DNA Health Analyses — Free DNA Health Analysis',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LandingScreen(),
        '/loading': (context) => const LoadingScreen(),
        '/results': (context) => const ResultsScreen(),
        '/privacy': (context) => const PrivacyPolicyScreen(),
        '/about': (context) => const AboutScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/snp-detail') {
          final result = settings.arguments as SnpResult;
          return MaterialPageRoute(
            builder: (_) => SnpDetailScreen(result: result),
          );
        }
        return null;
      },
    );
  }
}
