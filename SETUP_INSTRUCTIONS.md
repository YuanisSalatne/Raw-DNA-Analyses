# GenomeInsight — Setup Instructions

## Step 1: Install Flutter

Option A — Download and extract manually:
1. Go to https://docs.flutter.dev/get-started/install/windows/web
2. Download the Flutter SDK zip
3. Extract it to `C:\flutter`
4. Add `C:\flutter\bin` to your system PATH:
   - Press Win+R, type `sysdm.cpl`, press Enter
   - Click "Advanced" tab → "Environment Variables"
   - Under "User variables", edit "Path"
   - Add `C:\flutter\bin`
   - Click OK

Option B — Use the downloaded zip (if you already have it):
```
"C:\Program Files\7-Zip\7z.exe" x "%USERPROFILE%\Downloads\flutter_sdk.zip" -oC:\ -y
setx PATH "%PATH%;C:\flutter\bin"
```

## Step 2: Verify Flutter

Open a NEW terminal (important - so PATH is updated) and run:
```
flutter --version
flutter doctor
```

## Step 3: Build the Project

```
cd "C:\Users\ASUS Vivobook\Desktop\DNA webapp\genome_insight"
flutter pub get
flutter analyze --no-fatal-infos
flutter run -d chrome         # For development
flutter build web --release   # For production
```

## Step 4: Deploy

Upload the `build/web/` folder to Vercel, Netlify, or Firebase Hosting.

## Monetization Setup

1. Google AdSense: Apply at https://adsense.google.com
   - Replace `ca-pub-XXXXXXXXXXXXXXXX` in `lib/config/ad_config.dart` and `web/index.html`
2. Google Analytics: Set up at https://analytics.google.com
   - Replace `G-XXXXXXXXXX` in `web/index.html`
3. Affiliate links: Update URLs in `lib/config/ad_config.dart`
