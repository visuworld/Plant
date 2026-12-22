@echo off
setlocal
cd /d "%~dp0"

set PORT=8080
set URL=http://127.0.0.1:%PORT%

echo ========================================
echo   Farmassist - Localhost Launcher
echo ========================================

if not exist "build\web\index.html" (
    echo build\web not found. Building Flutter web app...
    where flutter >nul 2>nul
    if errorlevel 1 (
        echo ERROR: Flutter SDK not found in PATH.
        pause
        exit /b 1
    )
    call flutter pub get
    if errorlevel 1 (
        echo ERROR: flutter pub get failed.
        pause
        exit /b 1
    )
    call flutter build web --release
    if errorlevel 1 (
        echo ERROR: flutter build web failed.
        pause
        exit /b 1
    )
)

where python >nul 2>nul
if errorlevel 1 (
    echo ERROR: Python 3 is required to serve build\web on localhost.
    pause
    exit /b 1
)

echo Opening %URL% in your default browser...
start "" "%URL%"
echo Serving build\web at %URL% (Press Ctrl+C to stop)
python -m http.server %PORT% --directory build\web --bind 127.0.0.1
