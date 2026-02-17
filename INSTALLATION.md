# Installation Guide

Panduan lengkap instalasi dan setup project GetX State Management.

## 📋 Prerequisites

Sebelum memulai, pastikan Anda sudah menginstall:

- ✅ Flutter SDK (3.10.8 or higher)
- ✅ Dart SDK (included with Flutter)
- ✅ Android Studio / VS Code / Xcode
- ✅ Git (optional)

### Cek Flutter Installation

```bash
flutter --version
flutter doctor
```

Output yang diharapkan:
```
Flutter 3.10.8 • channel stable
Dart 3.0.0 • DevTools 2.23.1
```

---

## 🚀 Quick Installation

### 1. Clone atau Download Project

```bash
# Clone repository (jika ada)
git clone <repository-url>

# Atau download ZIP dan extract
```

### 2. Navigate to Project

```bash
cd getx_state_management
```

### 3. Install Dependencies

```bash
flutter pub get
```

Output yang diharapkan:
```
Resolving dependencies...
Got dependencies!
```

### 4. Run the App

```bash
flutter run
```

Pilih device (Android, iOS, Web, atau Desktop) dan app akan berjalan.

---

## 📦 Dependencies Breakdown

### Automatically Installed (Required)

Saat menjalankan `flutter pub get`, dependencies berikut akan terinstall:

#### 1. GetX (^4.6.6)
```yaml
get: ^4.6.6
```
- **Size:** ~500KB
- **Purpose:** State management, navigation, dependency injection
- **Videos:** 72-91, 93-94

#### 2. HTTP (^1.2.0)
```yaml
http: ^1.2.0
```
- **Size:** ~100KB
- **Purpose:** HTTP requests, API calls
- **Videos:** 88 (GetConnect)

#### 3. Intl (^0.19.0)
```yaml
intl: ^0.19.0
```
- **Size:** ~200KB
- **Purpose:** Date/number formatting, internationalization
- **Videos:** 86 (Translations)

#### 4. Cupertino Icons (^1.0.8)
```yaml
cupertino_icons: ^1.0.8
```
- **Size:** ~50KB
- **Purpose:** iOS-style icons

---

## 🔧 Optional Dependencies

### Get Storage (Video 92)

**Untuk apa?** Local storage (key-value database)

**Installation:**

1. Uncomment di `pubspec.yaml`:
```yaml
dependencies:
  get_storage: ^2.1.1
```

2. Install:
```bash
flutter pub get
```

3. Initialize di `main.dart`:
```dart
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(MyApp());
}
```

4. Usage:
```dart
final box = GetStorage();
box.write('name', 'John');
String name = box.read('name');
```

---

### Get CLI (Videos 93-94)

**Untuk apa?** Code generation, project scaffolding

**Installation (Global):**

```bash
dart pub global activate get_cli
```

**Verify:**
```bash
get --version
```

**Add to PATH (if needed):**

**Windows:**
```powershell
# Add to System Environment Variables
%USERPROFILE%\AppData\Local\Pub\Cache\bin
```

**macOS/Linux:**
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

**Usage:**
```bash
# Create new project
get create project:my_app

# Create page
get create page:home

# Create controller
get create controller:user
```

---

## 🔍 Verify Installation

### 1. Check Dependencies

```bash
flutter pub deps
```

Pastikan semua dependencies terinstall:
- ✅ get 4.6.6
- ✅ http 1.2.0
- ✅ intl 0.19.0
- ✅ cupertino_icons 1.0.8

### 2. Check for Errors

```bash
flutter analyze
```

Seharusnya tidak ada error, hanya warning tentang `print` dan `withOpacity` (tidak masalah untuk demo).

### 3. Run Tests (Optional)

```bash
flutter test
```

### 4. Build App (Optional)

```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web

# Windows
flutter build windows
```

---

## 📱 Running on Different Platforms

### Android

```bash
# List devices
flutter devices

# Run on specific device
flutter run -d <device-id>

# Run on all connected devices
flutter run -d all
```

### iOS (macOS only)

```bash
# Open iOS Simulator
open -a Simulator

# Run
flutter run
```

### Web

```bash
# Run on Chrome
flutter run -d chrome

# Run on Edge
flutter run -d edge
```

### Desktop

**Windows:**
```bash
flutter run -d windows
```

**macOS:**
```bash
flutter run -d macos
```

**Linux:**
```bash
flutter run -d linux
```

---

## 🐛 Troubleshooting

### Issue 1: "flutter: command not found"

**Solution:**
```bash
# Add Flutter to PATH
export PATH="$PATH:/path/to/flutter/bin"

# Or reinstall Flutter
```

### Issue 2: "pub get failed"

**Solution:**
```bash
flutter clean
flutter pub get
```

### Issue 3: "Version solving failed"

**Solution:**
```bash
# Update Flutter
flutter upgrade

# Update dependencies
flutter pub upgrade --major-versions
```

### Issue 4: "GetX not found"

**Solution:**
```bash
# Clear cache
flutter pub cache repair

# Reinstall
flutter pub get
```

### Issue 5: "Get CLI not found"

**Solution:**
```bash
# Reinstall globally
dart pub global activate get_cli

# Add to PATH
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### Issue 6: Build errors on Android

**Solution:**
```bash
cd android
./gradlew clean

cd ..
flutter clean
flutter pub get
flutter run
```

### Issue 7: Build errors on iOS

**Solution:**
```bash
cd ios
pod install
pod update

cd ..
flutter clean
flutter pub get
flutter run
```

---

## 📊 Installation Checklist

- [ ] Flutter SDK installed
- [ ] Project downloaded/cloned
- [ ] `flutter pub get` executed successfully
- [ ] No errors in `flutter analyze`
- [ ] App runs with `flutter run`
- [ ] (Optional) Get Storage installed
- [ ] (Optional) Get CLI installed globally
- [ ] All demo pages accessible
- [ ] No runtime errors

---

## 🎯 Next Steps

After successful installation:

1. ✅ Run the app: `flutter run`
2. ✅ Explore demo pages from home screen
3. ✅ Read [QUICK_START.md](QUICK_START.md) for GetX basics
4. ✅ Check [DEPENDENCIES.md](DEPENDENCIES.md) for package details
5. ✅ Review [IMPLEMENTATION_SUMMARY.md](IMPLEMENTATION_SUMMARY.md) for features
6. ✅ Try [GET_STORAGE_GUIDE.md](GET_STORAGE_GUIDE.md) for local storage

---

## 📚 Additional Resources

- [Flutter Installation](https://docs.flutter.dev/get-started/install)
- [GetX Documentation](https://pub.dev/packages/get)
- [Dart Pub](https://pub.dev/)
- [Flutter Packages](https://pub.dev/flutter)

---

## 💡 Tips

1. **Always run `flutter pub get`** after modifying `pubspec.yaml`
2. **Use `flutter clean`** if you encounter build issues
3. **Keep Flutter updated** with `flutter upgrade`
4. **Check `flutter doctor`** regularly for system issues
5. **Use hot reload** (press `r` in terminal) during development
6. **Use hot restart** (press `R` in terminal) for major changes

---

**Installation complete! Ready to explore GetX! 🚀**
