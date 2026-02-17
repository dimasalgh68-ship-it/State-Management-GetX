# Dependencies Guide

Panduan lengkap tentang dependencies yang digunakan dalam project GetX State Management.

## 📦 Required Dependencies

### 1. GetX (^4.6.6)
**Video Coverage:** 72-91, 93-94

```yaml
get: ^4.6.6
```

**Fitur yang digunakan:**
- ✅ State Management (Reactive, GetBuilder, Obx)
- ✅ Navigation (Get.to, Get.back, Get.toNamed)
- ✅ Dependency Injection (Get.put, Get.lazyPut, Get.putAsync, Get.create)
- ✅ Bindings (Route-based dependency management)
- ✅ Translations (Multi-language support)
- ✅ Theme Management (Dark/Light mode)
- ✅ GetConnect (HTTP client)
- ✅ GetUtils (Validation utilities)
- ✅ StateMixin (State status management)
- ✅ UI Components (SnackBar, Dialog, BottomSheet)

**Installation:**
```bash
flutter pub add get
```

**Import:**
```dart
import 'package:get/get.dart';
```

---

### 2. HTTP (^1.2.0)
**Video Coverage:** 88 (GetConnect)

```yaml
http: ^1.2.0
```

**Digunakan untuk:**
- HTTP requests dengan GetConnect
- API integration
- RESTful API calls

**Installation:**
```bash
flutter pub add http
```

**Import:**
```dart
import 'package:http/http.dart' as http;
```

**Note:** GetConnect sudah include HTTP client, tapi package ini ditambahkan untuk compatibility dan fitur tambahan.

---

### 3. Intl (^0.19.0)
**Video Coverage:** 86 (Translations)

```yaml
intl: ^0.19.0
```

**Digunakan untuk:**
- Date/Time formatting
- Number formatting
- Currency formatting
- Internationalization helpers

**Installation:**
```bash
flutter pub add intl
```

**Import:**
```dart
import 'package:intl/intl.dart';
```

**Contoh penggunaan:**
```dart
// Date formatting
String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

// Number formatting
String formattedNumber = NumberFormat('#,###').format(1000000);

// Currency formatting
String formattedCurrency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ').format(50000);
```

---

## 📦 Optional Dependencies

### 4. Get Storage (^2.1.1) - OPTIONAL
**Video Coverage:** 92

```yaml
get_storage: ^2.1.1
```

**Digunakan untuk:**
- Local storage (key-value)
- Persistent data
- Cache management
- User preferences

**Installation:**
```bash
flutter pub add get_storage
```

**Setup:**
```dart
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(MyApp());
}
```

**Contoh penggunaan:**
```dart
final box = GetStorage();

// Write
box.write('name', 'John Doe');

// Read
String name = box.read('name') ?? 'Guest';

// Remove
box.remove('name');

// Clear all
box.erase();
```

**Note:** Package ini di-comment di pubspec.yaml. Uncomment jika ingin menggunakan fitur Get Storage.

---

### 5. Get CLI (^1.9.0) - OPTIONAL
**Video Coverage:** 93-94

```yaml
# dev_dependencies:
#   get_cli: ^1.9.0
```

**Digunakan untuk:**
- Code generation
- Project scaffolding
- Create pages, controllers, bindings
- Productivity tools

**Installation (Global):**
```bash
dart pub global activate get_cli
```

**Verifikasi:**
```bash
get --version
```

**Commands:**
```bash
# Create new project
get create project:my_app

# Create page with controller and binding
get create page:home

# Create controller
get create controller:user

# Create view
get create view:profile

# Create provider (API)
get create provider:api
```

**Note:** Get CLI diinstall secara global, bukan sebagai dependency project.

---

## 🔧 Dev Dependencies

### Flutter Lints (^6.0.0)

```yaml
flutter_lints: ^6.0.0
```

**Digunakan untuk:**
- Code quality
- Best practices enforcement
- Static analysis

---

## 📋 Complete pubspec.yaml

```yaml
name: getx_state_management
description: "Complete GetX State Management Demo"
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: ^3.10.8

dependencies:
  flutter:
    sdk: flutter
  
  cupertino_icons: ^1.0.8
  
  # GetX - State Management, Navigation, Dependency Injection
  get: ^4.6.6
  
  # HTTP - For API calls
  http: ^1.2.0
  
  # Intl - For internationalization
  intl: ^0.19.0
  
  # Get Storage - Local Storage (Optional)
  # get_storage: ^2.1.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  
  # Get CLI - Code generation (Optional, install globally)
  # get_cli: ^1.9.0

flutter:
  uses-material-design: true
```

---

## 🚀 Installation Steps

### 1. Install Required Dependencies

```bash
cd getx_state_management
flutter pub get
```

### 2. Install Optional Dependencies (if needed)

**Get Storage:**
```bash
flutter pub add get_storage
```

**Get CLI (Global):**
```bash
dart pub global activate get_cli
```

### 3. Verify Installation

```bash
flutter pub deps
```

---

## 📊 Dependency Tree

```
getx_state_management
├── get (^4.6.6)
│   ├── State Management
│   ├── Navigation
│   ├── Dependency Injection
│   ├── Bindings
│   ├── Translations
│   ├── Theme Management
│   ├── GetConnect
│   ├── GetUtils
│   └── StateMixin
├── http (^1.2.0)
│   └── HTTP requests
├── intl (^0.19.0)
│   └── Internationalization
└── get_storage (^2.1.1) [OPTIONAL]
    └── Local storage
```

---

## 🎯 Feature to Dependency Mapping

| Feature | Dependency | Video |
|---------|-----------|-------|
| State Management | get | 72-74 |
| Lifecycle | get | 75 |
| Workers | get | 76 |
| Navigation | get | 77-78 |
| SnackBar/Dialog | get | 79-81 |
| Dependency Injection | get | 82-84 |
| Bindings | get | 85 |
| Translations | get + intl | 86 |
| Theme | get | 87 |
| GetConnect | get + http | 88 |
| GetUtils | get | 91 |
| StateMixin | get | 90 |
| Get Storage | get_storage | 92 |
| Get CLI | get_cli | 93-94 |

---

## 💡 Tips

1. **GetX is all-in-one**: Sebagian besar fitur sudah include di package `get`
2. **HTTP optional**: GetConnect sudah punya HTTP client, tapi `http` package ditambahkan untuk compatibility
3. **Intl for formatting**: Berguna untuk format tanggal, angka, dan currency
4. **Get Storage separate**: Harus diinstall terpisah jika ingin local storage
5. **Get CLI global**: Install secara global, bukan per-project

---

## 🔄 Update Dependencies

```bash
# Check outdated packages
flutter pub outdated

# Update to latest compatible versions
flutter pub upgrade

# Update to latest versions (may break)
flutter pub upgrade --major-versions
```

---

## 🆘 Troubleshooting

### Issue: Get package not found
```bash
flutter clean
flutter pub get
```

### Issue: Version conflict
```bash
flutter pub upgrade --major-versions
```

### Issue: Get CLI not found
```bash
# Add to PATH
export PATH="$PATH":"$HOME/.pub-cache/bin"

# Or reinstall
dart pub global activate get_cli
```

---

## 📚 Resources

- [GetX Package](https://pub.dev/packages/get)
- [HTTP Package](https://pub.dev/packages/http)
- [Intl Package](https://pub.dev/packages/intl)
- [Get Storage Package](https://pub.dev/packages/get_storage)
- [Get CLI Package](https://pub.dev/packages/get_cli)

---

**All dependencies are properly configured and ready to use! 🚀**
