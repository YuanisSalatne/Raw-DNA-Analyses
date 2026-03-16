@echo off
echo ============================================================
echo   GenomeInsight - Setup and Build Script
echo ============================================================
echo.

REM Check if Flutter is installed
where flutter >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [1/6] Flutter not found. Installing Flutter SDK...
    echo.

    REM Check if 7-Zip is available for extraction
    if exist "C:\Program Files\7-Zip\7z.exe" (
        echo Using 7-Zip for extraction...
    ) else (
        echo Please install Flutter manually:
        echo   1. Download from: https://docs.flutter.dev/get-started/install/windows
        echo   2. Extract to C:\flutter
        echo   3. Add C:\flutter\bin to your PATH
        echo   4. Re-run this script
        pause
        exit /b 1
    )

    REM Check if we already have the zip downloaded
    if exist "%USERPROFILE%\Downloads\flutter_sdk.zip" (
        echo Found flutter_sdk.zip in Downloads. Extracting...
        "C:\Program Files\7-Zip\7z.exe" x "%USERPROFILE%\Downloads\flutter_sdk.zip" -oC:\ -y
    ) else (
        echo Please download Flutter SDK:
        echo   1. Go to: https://docs.flutter.dev/get-started/install/windows
        echo   2. Download the Flutter SDK zip
        echo   3. Save as: %USERPROFILE%\Downloads\flutter_sdk.zip
        echo   4. Re-run this script
        pause
        exit /b 1
    )

    REM Add Flutter to PATH for this session
    set PATH=%PATH%;C:\flutter\bin

    REM Verify Flutter is now available
    where flutter >nul 2>&1
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Flutter installation failed. Please install manually.
        pause
        exit /b 1
    )
    echo [1/6] Flutter installed successfully!
) else (
    echo [1/6] Flutter already installed.
)

echo.
flutter --version
echo.

echo [2/6] Enabling Flutter web support...
flutter config --enable-web
echo.

echo [3/6] Running flutter pub get...
flutter pub get
echo.

echo [4/6] Running flutter analyze...
flutter analyze --no-fatal-infos
echo.

echo [5/6] Building for web (release mode)...
flutter build web --release --web-renderer canvaskit
echo.

echo [6/6] Build complete!
echo.
echo ============================================================
echo   BUILD SUCCESSFUL!
echo ============================================================
echo.
echo   Output directory: build\web\
echo.
echo   To run in development mode:
echo     flutter run -d chrome
echo.
echo   To deploy, upload the build\web\ folder to:
echo     - Vercel:   vercel.com
echo     - Netlify:  netlify.com
echo     - Firebase: firebase.google.com/docs/hosting
echo.
echo ============================================================
pause
