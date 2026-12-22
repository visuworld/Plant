# Farmassist

<p align="center"><img src="./docs/img/app_icon.png" width="20%" height="20%"></p>

Farmassist is a smart farming application built with **Flutter (Dart 3)** for farm management and AI-powered plant disease detection. This repository has been migrated to **Flutter 3.47+ / Dart 3** and runs out of the box on **localhost (web)** and **Android** using local demo services (no Firebase setup required).

## Localhost par kaise run karein (How to Run on Localhost)

### 1. Kya-kya required hoga (Prerequisites)

| Requirement | Version / Details | Kis kaam aata hai? |
| :--- | :--- | :--- |
| **OS** | Windows 10/11 (macOS/Linux par manual commands use karein) | `run.bat` Windows ke liye hai |
| **Flutter SDK** | `>= 3.47.x` (Dart `>= 3.0.0`) | Web/Android build karne ke liye (agar `build\web` pehle se bana hai to optional) |
| **Python 3** | `3.x` (`python` command PATH mein honi chahiye) | `build\web` ko localhost par serve karne ke liye |
| **Web Browser** | Chrome / Edge / Firefox | App ko `http://127.0.0.1:8080` par dekhne ke liye |
| **Java JDK 17 + Android SDK 35/36** | Sirf Android APK build ke liye | Localhost (web) run karne ke liye zaroori **nahi** hai |
| **Firebase / API Keys** | Required **nahi** hai | Local demo mode already enabled hai |

> **Important:** Yeh ek **Flutter (Dart)** project hai, Python project nahi — isliye **`pip install -r requirements.txt` use mat karein**. Saare app dependencies **[pubspec.yaml](./pubspec.yaml)** mein hain aur neeche di gayi ek command se install hote hain:
>
> ```bash
> flutter pub get
> ```
>
> ([requirements.txt](./requirements.txt) sirf reference checklist ke liye hai; Python ka `http.server` built-in hai, uske liye koi extra `pip` package nahi chahiye.)

### 2. Option A — One-Click Run (Recommended / Windows)

1. Project folder mein **[run.bat](./run.bat)** par **double-click** karein.
2. Agar `build\web` folder pehle se nahi hoga, to script automatically:
   - `flutter pub get`
   - `flutter build web --release`
   run karegi.
3. Fir local server port `8080` par start hoga aur browser automatically **http://127.0.0.1:8080** khol dega.
4. Server band karne ke liye terminal window mein `Ctrl+C` dabayein.

### 3. Option B — Manual Run on Localhost (Terminal / Command Prompt)

```bash
# Step 1: Dependencies install karein
flutter pub get

# Step 2: Flutter web release build banayein
flutter build web --release

# Step 3: Localhost par server start karein
python -m http.server 8080 --directory build/web --bind 127.0.0.1
```

Ab browser mein open karein: **http://127.0.0.1:8080** (ya `http://localhost:8080`).

> **Tip:** Agar `flutter` ya `python` command na mile, to check karein ki unka folder system `PATH` environment variable mein added hai (`flutter --version`, `python --version`).
> Agar port `8080` already busy ho, to `8080` ki jagah `8081` (ya koi aur free port) use karein.

## Features

The app currently includes **3 tabs** in the bottom navigation bar (IoT Monitoring has been removed):

1. **Manage (Farm Management)**
   - Track **planting** and **harvesting** records (pre-seeded in-memory store with tomato, corn, and potato entries).
   - View **agricultural news** (News API with local fallback articles).
   - Check **weather forecasts** (OpenWeather API with local fallback forecast).
   - View **statistics** including a harvest calendar and total yield bar chart (`fl_chart`).
2. **Detect (Plant Disease Detection)**
   - Select or capture a plant leaf image (`image_picker`).
   - Displays diagnosis & treatment cards for 6 disease classes:
     - Corn Common Rust
     - Corn Gray Leaf Spot
     - Potato Early Blight
     - Strawberry Leaf Scorch
     - Tomato Leaf Mold
     - Tomato Mosaic Virus
   - Includes a web-compatible demo classifier using the labels in [`assets/dict.txt`](./assets/dict.txt) (the original TensorFlow Lite model is still stored at [`assets/model.tflite`](./assets/model.tflite)).
3. **Me (User Profile & Authentication)**
   - Local demo authentication using the BLoC pattern (`bloc` / `flutter_bloc` / `formz`).
   - Default signed-in demo user: **`khusi`** (`khusi@farmassist.local`).
   - Log out, log in, and sign up flows all work locally.

## Latest Android APK

- Local release build output: `build/app/outputs/flutter-apk/app-release.apk`
- Signed with the debug key for local testing (`flutter build apk --release`).

To rebuild the APK:

```bash
flutter pub get
flutter build apk --release
```

## Requirements

See **[requirements.txt](./requirements.txt)** for system prerequisites and **[pubspec.yaml](./pubspec.yaml)** for the full list of Flutter/Dart packages.

### Key Prerequisites
- **Flutter SDK** `>= 3.47.x` (Dart `>= 3.0.0`)
- **Python 3.x** (used by `run.bat` to serve `build/web` on localhost)
- **Java JDK 17** & **Android SDK 35/36** (only needed for Android APK builds)

## Manual Commands

```bash
# Install dependencies
flutter pub get

# Build web bundle
flutter build web --release

# Serve locally
python -m http.server 8080 --directory build/web --bind 127.0.0.1

# Analyze Dart code
flutter analyze
```

## Key Flutter Packages

| Package | Purpose |
| :-- | :-- |
| `bloc` / `flutter_bloc` | State management using the BLoC pattern |
| `provider` | Dependency injection & change notifications |
| `formz` | Form input validation for Login / Sign Up |
| `fl_chart` | Harvest yield bar charts |
| `getwidget` | Pre-made Material UI components |
| `flutter_form_builder` | Planting & harvesting entry forms |
| `image_picker` | Camera / gallery image selection |
| `http` | Weather & News API requests |

## Project Structure

- `lib/main.dart`, `lib/app.dart`, `lib/app_theme.dart` — App entry point, routing, and theme
- `lib/bloc/` — Authentication, login, and sign-up BLoCs/Cubits
- `lib/data/` — Local demo repositories (auth, user, farm store, weather, news, disease classifier)
- `lib/ui/` — Screens for Farm Management, Disease Detection, Profile, Login/Sign Up
- `assets/` — Images, `model.tflite`, and `dict.txt`
- `android/` — Upgraded Android Gradle config (AGP `8.11.1`, Gradle `8.14`, Kotlin `2.2.20`, Java `17`)
- `web/` — Flutter web entry (`index.html` using `flutter_bootstrap.js`)
- `run.bat` — One-click Windows localhost launcher
- `requirements.txt` — System prerequisites and dependency summary
