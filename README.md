# Cross Platform App

A cross-platform mobile application built with Flutter.

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.x+
- Dart 3.x+
- Android Studio (for Android development)
- Xcode (for iOS development)

### Installation

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build

```bash
# Android APK
flutter build apk --debug

# iOS
flutter build ios --debug

# Web
flutter build web
```

## 📁 Project Structure

```
lib/
├── core/                  # Core utilities
│   ├── constants/         # App constants
│   └── theme/             # Theme configuration
├── features/              # Feature modules
│   ├── home/              # Home feature
│   └── settings/          # Settings feature
├── services/              # Shared services
│   ├── api/               # API client
│   ├── router/            # Navigation
│   └── storage/           # Local storage
└── main.dart              # App entry point
```

## 🛠️ Technologies

- **Flutter** - UI Framework
- **BLoC** - State Management
- **GoRouter** - Navigation
- **Dio** - HTTP Client
- **GetIt** - Dependency Injection

## 📄 License

MIT License