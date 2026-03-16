# GenomeInsight - Free DNA Health Analysis

A production-grade Flutter web app that analyzes raw DNA files (23andMe, AncestryDNA, MyHeritage, FTDNA) and provides instant health insights across 95+ genetic markers.

## Features

- 100% client-side processing (no DNA data leaves your browser)
- 95+ curated SNP health markers across 12 categories
- Multi-format parser (23andMe, AncestryDNA, MyHeritage, FTDNA)
- Dark theme with responsive design
- Google AdSense integration
- Affiliate placement system
- Privacy-first architecture

## Health Categories

- Cardiovascular
- Cancer Risk
- Autoimmune & Inflammatory
- Metabolism & Nutrition
- Pharmacogenomics
- Mental Health & Neurology
- Eye Health & Vision
- Skin & Appearance
- Musculoskeletal
- Endocrine & Hormones
- Respiratory
- Longevity & Aging

## Tech Stack

- Flutter 3.29+ (web)
- Dart 3.7+
- Provider (state management)
- fl_chart (data visualization)
- flutter_animate (animations)
- file_picker (file upload)
- Google Fonts (Inter + JetBrains Mono)

## Getting Started

```bash
flutter pub get
flutter run -d chrome
```

## Production Build

```bash
flutter build web --release --web-renderer canvaskit
```

Deploy the `build/web/` directory to Vercel, Netlify, or any static host.

## Monetization Setup

1. Apply for Google AdSense at adsense.google.com
2. Replace `ca-pub-XXXXXXXXXXXXXXXX` in `web/index.html` and `lib/config/ad_config.dart`
3. Set up Google Analytics at analytics.google.com
4. Replace `G-XXXXXXXXXX` in `web/index.html`
5. Update affiliate URLs in `lib/config/ad_config.dart`

## License

MIT
