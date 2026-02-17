# GetX State Management - Complete Demo

Demo lengkap Flutter tentang GetX State Management dari dasar sampai advanced features.

> 🚀 **[Quick Start Guide](QUICK_START.md)** - Get started with GetX in 5 minutes!

> 📦 **[Installation Guide](INSTALLATION.md)** - Complete installation and setup guide

> 📦 **[Dependencies Guide](DEPENDENCIES.md)** - Complete guide for all required packages

> 📋 **[View Complete Implementation Summary](IMPLEMENTATION_SUMMARY.md)** - Detailed overview of all implemented features

> 🎬 **[Video Narration Scripts](VIDEO_SCRIPTS.md)** - Complete narration scripts for all 23 videos

> 📦 **[Get Storage Guide](GET_STORAGE_GUIDE.md)** - Separate guide for Get Storage (Video 92)

## 📚 Fitur Demo (Video 72-94)

### 1. Unique ID Demo (Video 74)
Demonstrasi penggunaan Unique ID di GetBuilder untuk update widget spesifik.

### 2. Lifecycle Demo (Video 75)
Demonstrasi lifecycle methods di GetxController.

**Lifecycle Methods:**
- `onInit()` - Dipanggil pertama kali saat controller dibuat
- `onReady()` - Dipanggil setelah widget selesai di-render
- `onClose()` - Dipanggil saat controller dihapus dari memori

### 3. Workers Demo (Video 76)
Demonstrasi 4 jenis workers untuk bereaksi pada perubahan observable.

**4 Jenis Workers:**
1. **ever()** - Dipanggil setiap kali variable berubah
2. **once()** - Dipanggil hanya sekali saat variable pertama kali berubah
3. **debounce()** - Dipanggil setelah user berhenti mengetik (delay)
4. **interval()** - Dipanggil dengan interval tertentu selama variable berubah

### 4. Navigation Demo (Video 77)
Demonstrasi navigasi GetX tanpa BuildContext.

**Navigation Methods:**
- `Get.to()` - Navigasi ke halaman baru
- `Get.toNamed()` - Navigasi dengan named routes
- `Get.off()` - Replace halaman saat ini
- `Get.offAll()` - Hapus semua halaman sebelumnya
- `Get.back()` - Kembali ke halaman sebelumnya
- `Get.until()` - Kembali sampai kondisi terpenuhi

### 5. Dynamic URL Demo
Demonstrasi penggunaan parameter dinamis di routes seperti web routing.

**Jenis Parameter:**

1. **Single Parameter**
   - Route: `/user/:id`
   - Contoh: `/user/1`, `/user/42`
   - Akses: `Get.parameters['id']`

2. **Multiple Parameters**
   - Route: `/product/:productId/review/:reviewId`
   - Contoh: `/product/101/review/5`
   - Akses: `Get.parameters['productId']`, `Get.parameters['reviewId']`

3. **Query Parameters**
   - Route: `/search?query=keyword&filter=value`
   - Contoh: `/search?query=flutter&filter=recent`
   - Akses: `Get.parameters['query']`, `Get.parameters['filter']`

4. **Mixed Parameters**
   - Route: `/blog/:postId?sort=date&order=desc`
   - Contoh: `/blog/10?sort=likes&order=asc`
   - Akses: `Get.parameters['postId']`, `Get.parameters['sort']`

**Cara Mengakses Parameter:**
```dart
// Path parameter
final id = Get.parameters['id'];

// Query parameter
final query = Get.parameters['query'];

// Semua parameters
final allParams = Get.parameters;
```

### 6. SnackBar, Dialog & BottomSheet Demo (Videos 79-81)
Demonstrasi UI components GetX tanpa BuildContext.

**SnackBar Types:**
1. **Simple SnackBar** - SnackBar dasar dengan pesan
2. **Custom SnackBar** - SnackBar dengan custom style, icon, dan animasi
3. **SnackBar with Action** - SnackBar dengan tombol aksi (UNDO, etc)
4. **Floating SnackBar** - SnackBar mengambang dengan shadow dan blur

**Dialog Types:**
1. **Simple Dialog** - Dialog dasar dengan pesan
2. **Confirm Dialog** - Dialog konfirmasi dengan tombol Cancel & Confirm
3. **Custom Dialog** - Dialog dengan custom design dan gradient
4. **Input Dialog** - Dialog dengan form input

**BottomSheet Types:**
1. **Simple BottomSheet** - BottomSheet dasar
2. **Custom BottomSheet** - BottomSheet dengan gradient dan custom design
3. **Menu BottomSheet** - BottomSheet dengan list menu actions

**Keuntungan GetX UI Components:**
- ✅ Tidak perlu BuildContext
- ✅ Bisa dipanggil dari mana saja (controller, service, dll)
- ✅ Mudah dikustomisasi
- ✅ Animasi smooth dan built-in
- ✅ Auto dismiss dengan gesture
- ✅ Support barrier dismissible

### 7. Dependency Management (Videos 82-84)
Demonstrasi berbagai cara inject dependencies di GetX.

**Dependency Injection Methods:**
1. **Get.put()** - Instant injection, langsung dibuat
2. **Get.lazyPut()** - Lazy injection, dibuat saat pertama kali digunakan
3. **Get.putAsync()** - Async injection, untuk async initialization
4. **Get.create()** - Factory pattern, selalu membuat instance baru
5. **permanent** - Controller tidak akan dihapus dari memori
6. **tag** - Multiple instances dengan tag berbeda

### 8. Bindings (Video 85)
Demonstrasi Bindings untuk organize dependencies per route.

**Keuntungan Bindings:**
- ✅ Organisasi kode lebih baik
- ✅ Dependencies terpisah per route
- ✅ Lazy loading otomatis
- ✅ Auto dispose saat route dihapus
- ✅ Mudah di-test

### 9. Translations (Video 86)
Demonstrasi multi-language support dengan GetX.

**Features:**
- Support multiple languages (English, Indonesian, Spanish)
- Simple translation dengan `.tr`
- Translation dengan parameters `.trParams()`
- Dynamic language switching dengan `Get.updateLocale()`

### 10. Theme Management (Video 87)
Demonstrasi theme switching (Dark/Light mode).

**Features:**
- `Get.changeTheme()` - Change theme
- `Get.changeThemeMode()` - Toggle theme mode
- `Get.isDarkMode` - Check current theme
- `Get.theme` - Get current theme data

### 11. GetConnect (Video 88)
Demonstrasi HTTP client bawaan GetX untuk API requests.

**Features:**
- GET, POST, PUT, DELETE requests
- Automatic JSON parsing
- Interceptors support
- Authentication headers
- Timeout configuration

### 12. GetUtils (Video 91)
Demonstrasi utility functions dari GetX.

**Utility Methods:**
- `isEmail()` - Email validation
- `isPhoneNumber()` - Phone validation
- `isURL()` - URL validation
- `isNum()` - Numeric check
- `isPalindrome()` - Palindrome check
- Platform detection (Android, iOS, Web, Desktop)

### 13. StateMixin (Video 90)
Demonstrasi state management dengan status (loading, success, error, empty).

**Features:**
- Loading state dengan CircularProgressIndicator
- Success state dengan data
- Error state dengan error message
- Empty state untuk no data

### 14. Get CLI (Videos 93-94)
Dokumentasi lengkap Get CLI untuk code generation.

**Commands:**
- `get create project` - Create new project
- `get create page:name` - Generate page with controller and binding
- `get create controller:name` - Generate controller
- `get create view:name` - Generate view
- `get create provider:name` - Generate API provider

## Struktur Project

```
lib/
├── main.dart                          # Home page dengan navigasi & routes
├── controllers/
│   ├── counter_controller.dart        # Controller untuk Unique ID demo
│   ├── lifecycle_controller.dart      # Controller dengan lifecycle methods
│   ├── workers_controller.dart        # Controller dengan workers
│   ├── dependency_controller.dart     # Controllers untuk dependency demo
│   └── binding_controllers.dart       # Controllers untuk bindings demo
├── bindings/
│   └── home_binding.dart              # Bindings untuk organize dependencies
├── translations/
│   └── app_translations.dart          # Multi-language translations
└── pages/
    ├── unique_id_page.dart            # Halaman demo Unique ID
    ├── lifecycle_page.dart            # Halaman demo Lifecycle
    ├── workers_page.dart              # Halaman demo Workers
    ├── navigation_page.dart           # Halaman demo Navigation
    ├── dynamic_url_page.dart          # Halaman demo Dynamic URL
    ├── snackbar_dialog_page.dart      # Halaman demo SnackBar, Dialog & BottomSheet
    ├── dependency_page.dart           # Halaman demo Dependency Management
    ├── bindings_page.dart             # Halaman demo Bindings
    ├── advanced_features_page.dart    # Halaman demo Advanced Features
    └── get_cli_page.dart              # Halaman dokumentasi Get CLI
```

## Cara Menjalankan

### 1. Install Dependencies

```bash
cd getx_state_management
flutter pub get
```

### 2. Run the App

```bash
flutter run
```

### 3. Optional: Install Get Storage (Video 92)

Jika ingin menggunakan Get Storage, uncomment di `pubspec.yaml`:

```yaml
dependencies:
  get_storage: ^2.1.1
```

Lalu jalankan:
```bash
flutter pub get
```

### 4. Optional: Install Get CLI (Videos 93-94)

```bash
dart pub global activate get_cli
```

Verifikasi:
```bash
get --version
```

> 📦 Lihat [DEPENDENCIES.md](DEPENDENCIES.md) untuk detail lengkap tentang semua dependencies.

## 🎓 Learning Path

Ikuti urutan ini untuk belajar GetX secara bertahap:

1. **Basic State Management** (Videos 72-74)
   - Mulai dengan Unique ID untuk memahami reactive updates
   
2. **Lifecycle & Workers** (Videos 75-76)
   - Pelajari lifecycle methods dan reactive workers
   
3. **Navigation** (Videos 77-78)
   - Navigation tanpa BuildContext dan dynamic URLs
   
4. **UI Components** (Videos 79-81)
   - SnackBar, Dialog, dan BottomSheet
   
5. **Dependency Management** (Videos 82-85)
   - Berbagai cara inject dependencies dan Bindings
   
6. **Advanced Features** (Videos 86-91)
   - Translations, Theme, GetConnect, Utils, StateMixin
   
7. **Tools** (Videos 93-94)
   - Get CLI untuk code generation

## 🎯 Key Concepts

### Reactive Programming
```dart
// Observable variable
final count = 0.obs;

// Update UI automatically
Obx(() => Text('$count'))

// Or use GetBuilder
GetBuilder<Controller>(
  builder: (controller) => Text('${controller.count}')
)
```

### Dependency Injection
```dart
// Instant
Get.put(Controller());

// Lazy
Get.lazyPut(() => Controller());

// Async
Get.putAsync(() => Controller().init());

// Factory
Get.create(() => Controller());
```

### Navigation
```dart
// Simple navigation
Get.to(NextPage());

// Named routes
Get.toNamed('/home');

// With parameters
Get.toNamed('/user/123');

// Back
Get.back();
```

### Bindings
```dart
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => UserController());
  }
}

// In routes
GetPage(
  name: '/home',
  page: () => HomePage(),
  binding: HomeBinding(),
)
```

## Dynamic URL Routes Configuration

```dart
GetMaterialApp(
  getPages: [
    // Single parameter
    GetPage(name: '/user/:id', page: () => UserDetailPage()),
    
    // Multiple parameters
    GetPage(
      name: '/product/:productId/review/:reviewId',
      page: () => ProductReviewPage()
    ),
    
    // Query parameters (no special syntax needed)
    GetPage(name: '/search', page: () => SearchPage()),
    
    // Mixed parameters
    GetPage(name: '/blog/:postId', page: () => BlogPostPage()),
  ],
)
```

## Navigation dengan Dynamic URL

```dart
// Single parameter
Get.toNamed('/user/42');

// Multiple parameters
Get.toNamed('/product/101/review/5');

// Query parameters
Get.toNamed('/search?query=flutter&filter=recent');

// Mixed parameters
Get.toNamed('/blog/10?sort=likes&order=asc');
```

## GetX UI Components Examples

### SnackBar
```dart
// Simple SnackBar
Get.snackbar('Title', 'Message');

// Custom SnackBar
Get.snackbar(
  'Title',
  'Message',
  snackPosition: SnackPosition.TOP,
  backgroundColor: Colors.purple,
  colorText: Colors.white,
  icon: Icon(Icons.star),
  duration: Duration(seconds: 3),
);

// SnackBar with Action
Get.snackbar(
  'Title',
  'Message',
  mainButton: TextButton(
    onPressed: () => Get.back(),
    child: Text('UNDO'),
  ),
);
```

### Dialog
```dart
// Simple Dialog
Get.defaultDialog(
  title: 'Title',
  middleText: 'Message',
  textConfirm: 'OK',
  onConfirm: () => Get.back(),
);

// Confirm Dialog
Get.defaultDialog(
  title: 'Confirm',
  middleText: 'Are you sure?',
  textCancel: 'Cancel',
  textConfirm: 'Delete',
  onConfirm: () => Get.back(),
);

// Custom Dialog
Get.dialog(
  Dialog(
    child: Container(
      // Custom widget
    ),
  ),
);
```

### BottomSheet
```dart
// Simple BottomSheet
Get.bottomSheet(
  Container(
    child: Column(
      children: [
        // Your widgets
      ],
    ),
  ),
);

// Custom BottomSheet
Get.bottomSheet(
  Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(...),
    ),
    child: // Your widgets
  ),
  isDismissible: true,
  enableDrag: true,
);
```

## GetX Navigation Advantages

- ✅ Tidak perlu BuildContext
- ✅ Dynamic URL parameters seperti web
- ✅ Query string support
- ✅ Type-safe dengan GetPage
- ✅ Mudah passing data
- ✅ Built-in dialog, bottomsheet, snackbar

## 📱 Implemented Features

### ✅ State Management
- [x] Reactive variables with `.obs`
- [x] GetBuilder for simple state management
- [x] Obx for reactive widgets
- [x] GetX widget for reactive state
- [x] Unique ID for targeted updates

### ✅ Lifecycle Management
- [x] onInit() - Initialization
- [x] onReady() - After build
- [x] onClose() - Cleanup

### ✅ Workers
- [x] ever() - Every change
- [x] once() - First change only
- [x] debounce() - After delay
- [x] interval() - Periodic updates

### ✅ Navigation
- [x] Get.to() - Push
- [x] Get.toNamed() - Named routes
- [x] Get.off() - Replace
- [x] Get.offAll() - Clear stack
- [x] Get.back() - Pop
- [x] Dynamic URL parameters
- [x] Query parameters

### ✅ UI Components
- [x] SnackBar (simple, custom, with action, floating)
- [x] Dialog (simple, confirm, custom, input)
- [x] BottomSheet (simple, custom, menu)

### ✅ Dependency Management
- [x] Get.put() - Instant injection
- [x] Get.lazyPut() - Lazy injection
- [x] Get.putAsync() - Async injection
- [x] Get.create() - Factory pattern
- [x] permanent - Never delete
- [x] tag - Multiple instances

### ✅ Bindings
- [x] Route-based bindings
- [x] Initial bindings
- [x] Lazy dependency injection
- [x] Auto dispose

### ✅ Internationalization
- [x] Multiple languages support
- [x] .tr for simple translation
- [x] .trParams() for parameterized translation
- [x] Get.updateLocale() for language switching

### ✅ Theme Management
- [x] Get.changeTheme() - Change theme
- [x] Get.changeThemeMode() - Toggle mode
- [x] Get.isDarkMode - Check current theme
- [x] Light/Dark theme support

### ✅ HTTP Client
- [x] GetConnect for API calls
- [x] GET, POST, PUT, DELETE methods
- [x] Interceptors
- [x] Automatic JSON parsing
- [x] Timeout configuration

### ✅ Utilities
- [x] Email validation
- [x] Phone validation
- [x] URL validation
- [x] Numeric check
- [x] Platform detection

### ✅ State Status
- [x] StateMixin for status management
- [x] Loading state
- [x] Success state
- [x] Error state
- [x] Empty state

### ✅ CLI Tools
- [x] Documentation for Get CLI
- [x] Project generation commands
- [x] Code generation commands
- [x] Best practices guide

## Tips

- Gunakan Unique ID untuk optimasi performa
- Manfaatkan lifecycle methods untuk cleanup
- Workers hanya bekerja dengan observable variables (`.obs`)
- Dynamic URL cocok untuk deep linking
- Query parameters otomatis di-parse oleh GetX
- Gunakan named routes untuk aplikasi besar
- SnackBar, Dialog, dan BottomSheet bisa dipanggil dari controller
- Tidak perlu BuildContext untuk UI components GetX
- Gunakan `Get.back()` untuk menutup dialog/bottomsheet/snackbar
- Gunakan Bindings untuk organize dependencies per route
- Get.lazyPut untuk lazy loading controllers
- Get.putAsync untuk async initialization
- Get.create untuk factory pattern (always new instance)
- Gunakan translations untuk multi-language support
- GetConnect untuk HTTP requests yang mudah
- StateMixin untuk state management dengan status
- Get CLI untuk code generation dan konsistensi struktur

## Video Series Coverage

✅ Flutter 72 — State Management GetX
✅ Flutter 73 — GetX State Manager
✅ Flutter 74 — GetX Unique ID
✅ Flutter 75 — GetX Life Cycle
✅ Flutter 76 — GetX Workers
✅ Flutter 77 — GetX Navigation
✅ Flutter 78 — GetX Dynamic URL
✅ Flutter 79 — GetX SnackBar
✅ Flutter 80 — GetX Dialog
✅ Flutter 81 — GetX Bottom Sheets
✅ Flutter 82 — GetX Dependency Management
✅ Flutter 83 — Get.putAsync
✅ Flutter 84 — Get.create
✅ Flutter 85 — GetX Bindings
✅ Flutter 86 — GetX Translations
✅ Flutter 87 — GetX Change Theme
✅ Flutter 88 — GetX GetConnect
✅ Flutter 89 — GetX Other Advance APIs
✅ Flutter 90 — GetX StateMixin
✅ Flutter 91 — GetX GetUtils
📦 Flutter 92 — GetX Get Storage (See [GET_STORAGE_GUIDE.md](GET_STORAGE_GUIDE.md))
✅ Flutter 93 — GetX Get CLI
✅ Flutter 94 — GetX Get CLI Review

**Note:** Get Storage (Video 92) requires a separate package installation. See the dedicated guide for implementation details.
