<<<<<<< HEAD
# 🅿️ Parking App

A smart parking app built with Flutter using MVVM architecture and GetX state management.

---

## 📋 Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Flavors & Environments](#flavors--environments)
- [Development](#development)
- [Code Quality](#code-quality)
- [CI/CD](#cicd)
- [Contributing](#contributing)

---

## ✨ Features

- 🔐 User Authentication (Email, Phone, OTP)
- 🗺️ Find Nearby Parking Locations
- 📅 Book Parking Spots
- 📱 QR Code Scanning for Fast Parking
- 💳 Payment Integration
- 📊 Booking History
- 🌙 Beautiful UI with Dark Mode Support

---

## 🏗️ Architecture

This project follows **MVVM (Model-View-ViewModel)** architecture with **GetX** for state management.

```
┌─────────────────────────────────────────────────────────┐
│                        Views (UI)                        │
├─────────────────────────────────────────────────────────┤
│                  Controllers (ViewModels)                │
├─────────────────────────────────────────────────────────┤
│                     Services (API, Storage)              │
├─────────────────────────────────────────────────────────┤
│                      Models (Data)                       │
└─────────────────────────────────────────────────────────┘
```

### Key Patterns

| Pattern | Implementation |
|---------|---------------|
| State Management | GetX |
| Error Handling | Result Pattern (Sealed Classes) |
| Dependency Injection | GetX Bindings |
| API Client | HTTP with centralized error handling |

---

## 📁 Project Structure

```
lib/
├── bindings/           # GetX dependency injection
│   └── initial_binding.dart
├── config/             # Environment configuration
│   └── env_config.dart
├── controllers/        # ViewModels (business logic)
│   ├── base_controller.dart
│   ├── auth_controller.dart
│   ├── home_controller.dart
│   └── booking_controller.dart
├── core/
│   └── errors/         # Error handling
│       ├── failures.dart
│       ├── result.dart
│       └── exception_handler.dart
├── models/             # Data models
│   ├── user_model.dart
│   ├── parking_model.dart
│   └── booking_model.dart
├── services/           # API & local services
│   ├── api_service.dart
│   ├── api_endpoints.dart
│   ├── app_info_service.dart
│   └── storage_service.dart
├── utils/              # Utilities & helpers
│   └── app_utils.dart
├── views/              # UI screens & widgets
├── main.dart           # Default entry point
├── main_staging.dart   # Staging entry point
└── main_prod.dart      # Production entry point
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.x+
- Dart 3.x+
- Android Studio / VS Code
- Xcode (for iOS development)

### Installation

```bash
# Clone the repository
git clone https://github.com/Tecbeckp/ParkThat-App.git

# Navigate to project
cd ParkThat-App

# Install dependencies
flutter pub get

# Run the app (staging)
flutter run --flavor staging -t lib/main_staging.dart
```

---

## 🌍 Flavors & Environments

The app supports two environments:

| Environment | API | App Name | Entry Point |
|-------------|-----|----------|-------------|
| **Staging** | `staging-api.parkthat.com` | ParkThat Staging | `main_staging.dart` |
| **Production** | `api.parkthat.com` | ParkThat | `main_prod.dart` |

### Running Different Flavors

```bash
# Staging (Development)
flutter run --flavor staging -t lib/main_staging.dart

# Production
flutter run --flavor prod -t lib/main_prod.dart
```

### Building APKs

```bash
# Staging APK
flutter build apk --release --flavor staging -t lib/main_staging.dart

# Production APK
flutter build apk --release --flavor prod -t lib/main_prod.dart
```

> **Note:** For iOS setup, see [FLAVORS_SETUP.md](FLAVORS_SETUP.md)

---

## 💻 Development

### VS Code (Recommended)

The project includes pre-configured launch configurations. Use:
- `Staging` - Debug staging build
- `Production` - Debug production build
- `Staging (Profile)` - Profile mode for performance testing

### Pre-commit Hooks

We use **Lefthook** for pre-commit hooks:

```bash
# Install lefthook
brew install lefthook

# Activate hooks
lefthook install
```

Hooks run automatically on:
- **Pre-commit**: `flutter analyze`, `dart format`
- **Pre-push**: `flutter analyze`, `flutter test`

---

## 🔍 Code Quality

### Linting

Strict lint rules are configured in `analysis_options.yaml`:

```bash
# Run analyzer
flutter analyze

# Auto-fix issues
dart fix --apply

# Format code
dart format .
```

### Error Handling

Use the `Result` pattern for type-safe error handling:

```dart
Future<void> fetchData() async {
  final result = await handleResult(() async {
    return apiService.get<UserModel>('/user');
  });

  if (result != null) {
    // Success - use data
  }
  // Error is handled automatically
}
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

---

## 🔄 CI/CD

### GitHub Actions

| Workflow | Trigger | Action |
|----------|---------|--------|
| `build-apk.yml` | Push to `main` | Build Production APK |
| `build-staging-apk.yml` | Push to `staging` | Build Staging APK |

### APK Naming

- **Production**: `ParkThat-1.0.0+1.apk`
- **Staging**: `ParkThat-1.0.0+1-stag.apk`

---

## 🤝 Contributing

1. Create feature branch from `staging`
2. Make changes with proper lint checks
3. Create PR to `staging`
4. After testing, PR from `staging` to `main`

### Commit Convention

```
feat(auth): add phone login
fix(booking): resolve date picker issue
docs(readme): update installation steps
```

---

## 📄 License

This project is proprietary. All rights reserved.

---

## 📞 Contact

For questions or support, contact the development team.
=======
# Smart-Parking-App
Smart Parking App built with Flutter using MVVM and GetX. Features include user authentication (email/phone/OTP), nearby parking search, spot booking, QR-based entry, secure payments, booking history, and a modern UI with dark mode support.
>>>>>>> 24076bc437c2c48663e926e237683110be7f43f9
