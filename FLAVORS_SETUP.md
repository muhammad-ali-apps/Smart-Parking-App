# Flutter Flavors/Schemes Setup Guide

## Overview
This project has two environments configured:
- **Staging** - For development and testing
- **Production** - For live/release builds

---

## 🤖 Android Setup (Already Configured)

Android flavors are already set up in `android/app/build.gradle.kts`:

```kotlin
productFlavors {
    create("staging") {
        dimension = "environment"
        applicationIdSuffix = ".staging"
        versionNameSuffix = "-staging"
        resValue("string", "app_name", "ParkThat Staging")
    }
    create("prod") {
        dimension = "environment"
        resValue("string", "app_name", "ParkThat")
    }
}
```

### Run Commands:
```bash
# Run Staging
flutter run --flavor staging -t lib/main_staging.dart

# Run Production  
flutter run --flavor prod -t lib/main_prod.dart

# Build APK - Staging
flutter build apk --flavor staging -t lib/main_staging.dart

# Build APK - Production
flutter build apk --flavor prod -t lib/main_prod.dart

# Build App Bundle - Production
flutter build appbundle --flavor prod -t lib/main_prod.dart
```

---

## 🍎 iOS Setup (Manual Configuration Required)

### Step 1: Open Xcode
```bash
open ios/Runner.xcworkspace
```

### Step 2: Create Build Configurations

1. Click on **Runner** project in the left sidebar
2. Click on **Runner** under PROJECT (not TARGETS)
3. Go to **Info** tab
4. Under **Configurations**, you'll see Debug, Release, Profile
5. Click **+** to duplicate configurations:

| Original | Duplicate As |
|----------|-------------|
| Debug | Debug-staging |
| Debug | Debug-prod |
| Release | Release-staging |
| Release | Release-prod |
| Profile | Profile-staging |
| Profile | Profile-prod |

### Step 3: Create Schemes

1. Go to **Product → Scheme → Manage Schemes**
2. Click **+** to add new scheme
3. Create two schemes:
   - **staging** (Target: Runner)
   - **prod** (Target: Runner)

4. For each scheme, configure:

#### Staging Scheme:
- **Run**: Debug-staging
- **Test**: Debug-staging
- **Profile**: Profile-staging
- **Analyze**: Debug-staging
- **Archive**: Release-staging

#### Prod Scheme:
- **Run**: Debug-prod
- **Test**: Debug-prod
- **Profile**: Profile-prod
- **Analyze**: Debug-prod
- **Archive**: Release-prod

### Step 4: Configure Bundle Identifiers

1. Select **Runner** target
2. Go to **Build Settings**
3. Search for **Product Bundle Identifier**
4. Set different values per configuration:

| Configuration | Bundle Identifier |
|--------------|-------------------|
| Debug-staging | com.example.parkThat.staging |
| Release-staging | com.example.parkThat.staging |
| Debug-prod | com.example.parkThat |
| Release-prod | com.example.parkThat |

### Step 5: Configure Display Names

1. In **Build Settings**, search for **Product Name**
2. Set per configuration:

| Configuration | Product Name |
|--------------|--------------|
| *-staging | ParkThat Staging |
| *-prod | ParkThat |

### Step 6: Add Dart Entry Point

1. Go to **Build Settings**
2. Click **+** → **Add User-Defined Setting**
3. Add: `FLUTTER_TARGET`
4. Set values:

| Configuration | FLUTTER_TARGET |
|--------------|----------------|
| *-staging | lib/main_staging.dart |
| *-prod | lib/main_prod.dart |

### iOS Run Commands:
```bash
# Run Staging
flutter run --flavor staging -t lib/main_staging.dart

# Run Production
flutter run --flavor prod -t lib/main_prod.dart

# Build IPA - Staging
flutter build ipa --flavor staging -t lib/main_staging.dart

# Build IPA - Production
flutter build ipa --flavor prod -t lib/main_prod.dart
```

---

## 📁 Project Structure

```
lib/
├── config/
│   └── env_config.dart       # Environment configuration
├── main.dart                  # Default entry (staging)
├── main_staging.dart          # Staging entry point
└── main_prod.dart             # Production entry point
```

---

## 🔧 VS Code Launch Configuration (Optional)

Add to `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Staging",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_staging.dart",
      "args": ["--flavor", "staging"]
    },
    {
      "name": "Production",
      "request": "launch", 
      "type": "dart",
      "program": "lib/main_prod.dart",
      "args": ["--flavor", "prod"]
    }
  ]
}
```

---

## 🎯 Quick Reference

| Environment | Entry Point | Flavor | App ID Suffix |
|------------|-------------|--------|---------------|
| Staging | main_staging.dart | staging | .staging |
| Production | main_prod.dart | prod | (none) |
