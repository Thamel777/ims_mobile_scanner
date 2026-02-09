# IMS Mobile Scanner

A Flutter-based Inventory Management System (IMS) mobile application with barcode/QR code scanning capabilities and Firebase backend integration.

## Features

- 📱 Cross-platform (Android, iOS, Web)
- 🔐 Firebase Authentication
- 📊 Real-time Firebase Database integration
- 📷 Mobile barcode/QR code scanning
- 🎨 Material Design 3 UI
- 📦 Inventory management and tracking

## Prerequisites

Before setting up this project, ensure you have the following installed:

- **Flutter SDK** (3.9.2 or higher)
  - [Install Flutter](https://docs.flutter.dev/get-started/install)
- **Android Studio** or **Xcode** (for mobile development)
- **Git**
- **Firebase account** (free tier works)

### Verify Installation

```bash
flutter doctor
```

Ensure all required components show a checkmark.

## Firebase Setup

This project requires Firebase configuration. Follow these steps:

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Follow the setup wizard

### 2. Enable Firebase Services

In your Firebase project:
- **Authentication**: Enable Email/Password authentication
- **Realtime Database**: Create a database in your preferred region

### 3. Add Firebase to Your Apps

#### Android Setup

1. In Firebase Console, add an Android app
2. Package name: `com.example.ims_mobile_scanner`
3. Download `google-services.json`
4. Place it in `android/app/`

#### iOS Setup

1. In Firebase Console, add an iOS app
2. Bundle ID: `com.example.imsMobileScanner`
3. Download `GoogleService-Info.plist`
4. Add to `ios/Runner/`

#### Web Setup

1. In Firebase Console, add a Web app
2. Copy the configuration

### 4. Generate Firebase Options

Run the FlutterFire CLI to generate configuration:

```bash
# Install FlutterFire CLI (if not already installed)
dart pub global activate flutterfire_cli

# Configure Firebase for your Flutter project
flutterfire configure
```

This will create/update `lib/firebase_options.dart`.

## Installation

### 1. Clone the Repository

```bash
git clone <repository-url>
cd ims_mobile_scanner
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Verify Setup

```bash
flutter doctor
```

## Running the Application

### Run on All Available Devices

```bash
flutter run
```

### Run on Specific Device

1. List available devices:
```bash
flutter devices
```

2. Run on specific device:
```bash
# Android emulator
flutter run -d emulator-5554

# Physical device
flutter run -d <device-id>

# Chrome (web)
flutter run -d chrome
```

### Build for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── firebase_options.dart        # Firebase configuration
├── models/                      # Data models
│   └── item.dart
├── screens/                     # UI screens
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── inventory_list_screen.dart
│   └── ...
└── services/                    # Business logic & services
    └── ...

android/                         # Android-specific code
ios/                            # iOS-specific code
web/                            # Web-specific code
assets/                         # Images, logos, etc.
test/                           # Unit & widget tests
```

## Troubleshooting

### Firebase Duplicate App Error

If you see `[core/duplicate-app] A Firebase App named "[DEFAULT]" already exists`:
- This is handled automatically in the code
- Perform a hot restart (press `R` in terminal) or stop and re-run the app

### Build Errors

```bash
# Clean build cache
flutter clean

# Get dependencies again
flutter pub get

# Rebuild
flutter run
```

### Android Build Issues

```bash
cd android
./gradlew clean
cd ..
flutter run
```

### iOS Build Issues

```bash
cd ios
pod deintegrate
pod install
cd ..
flutter run
```

## Development

### Hot Reload

Press `r` in the terminal while the app is running to hot reload changes.

### Hot Restart

Press `R` in the terminal for a full restart.

### Debug Mode

The app runs in debug mode by default. DevTools are available at the URL shown in the terminal.

## Additional Documentation

- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [LOGIN_SCREEN_README.md](LOGIN_SCREEN_README.md) - Login screen documentation
- [SCANNER_README.md](SCANNER_README.md) - Scanner functionality
- [DASHBOARD_README.md](DASHBOARD_README.md) - Dashboard overview

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Material Design 3](https://m3.material.io/)

## License

This project is private and not published to pub.dev.
