# GetX Get Storage Guide (Video 92)

Get Storage adalah package terpisah untuk local storage yang sangat cepat dan ringan.

## 📦 Installation

Tambahkan ke `pubspec.yaml`:

```yaml
dependencies:
  get_storage: ^2.1.1
```

Jalankan:
```bash
flutter pub get
```

## 🚀 Initialization

Di `main.dart`:

```dart
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(MyApp());
}
```

## 💾 Basic Usage

### Write Data

```dart
final box = GetStorage();

// Write simple data
box.write('name', 'John Doe');
box.write('age', 25);
box.write('isLoggedIn', true);

// Write complex data
box.write('user', {
  'name': 'John',
  'email': 'john@example.com',
  'age': 25,
});

// Write list
box.write('favorites', ['item1', 'item2', 'item3']);
```

### Read Data

```dart
final box = GetStorage();

// Read simple data
String name = box.read('name') ?? 'Guest';
int age = box.read('age') ?? 0;
bool isLoggedIn = box.read('isLoggedIn') ?? false;

// Read complex data
Map<String, dynamic> user = box.read('user') ?? {};

// Read list
List<String> favorites = box.read('favorites') ?? [];
```

### Remove Data

```dart
final box = GetStorage();

// Remove single key
box.remove('name');

// Clear all data
box.erase();
```

### Check if Key Exists

```dart
final box = GetStorage();

if (box.hasData('name')) {
  print('Name exists');
}
```

## 🎯 Advanced Usage

### Listen to Changes

```dart
final box = GetStorage();

// Listen to specific key
box.listenKey('name', (value) {
  print('Name changed to: $value');
});

// Listen to all changes
box.listen(() {
  print('Storage changed');
});
```

### Multiple Containers

```dart
// Create named containers
final userBox = GetStorage('user');
final settingsBox = GetStorage('settings');

userBox.write('name', 'John');
settingsBox.write('theme', 'dark');
```

### With GetX Controller

```dart
class UserController extends GetxController {
  final box = GetStorage();
  
  // Observable from storage
  String get name => box.read('name') ?? 'Guest';
  
  void saveName(String name) {
    box.write('name', name);
    update(); // Update UI
  }
  
  void logout() {
    box.erase();
    update();
  }
}
```

### Reactive Storage

```dart
class SettingsController extends GetxController {
  final box = GetStorage();
  
  // Create reactive variable from storage
  late final isDarkMode = box.read('isDarkMode') ?? false.obs;
  
  @override
  void onInit() {
    // Listen to changes and save to storage
    ever(isDarkMode, (value) {
      box.write('isDarkMode', value);
    });
    super.onInit();
  }
  
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }
}
```

## 📊 Complete Example

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: StoragePage(),
    );
  }
}

class StorageController extends GetxController {
  final box = GetStorage();
  
  final name = ''.obs;
  final counter = 0.obs;
  
  @override
  void onInit() {
    // Load from storage
    name.value = box.read('name') ?? '';
    counter.value = box.read('counter') ?? 0;
    super.onInit();
  }
  
  void saveName(String value) {
    name.value = value;
    box.write('name', value);
  }
  
  void increment() {
    counter.value++;
    box.write('counter', counter.value);
  }
  
  void clearAll() {
    box.erase();
    name.value = '';
    counter.value = 0;
  }
}

class StoragePage extends StatelessWidget {
  final controller = Get.put(StorageController());
  final nameController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Get Storage Demo')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => controller.saveName(nameController.text),
              child: Text('Save Name'),
            ),
            SizedBox(height: 20),
            Obx(() => Text('Saved Name: ${controller.name}')),
            SizedBox(height: 20),
            Obx(() => Text('Counter: ${controller.counter}',
                style: TextStyle(fontSize: 32))),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.increment,
              child: Text('Increment'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: controller.clearAll,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('Clear All'),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 🔥 Features

- ✅ Very fast (faster than SharedPreferences)
- ✅ No need for async/await
- ✅ Support for all data types
- ✅ Listen to changes
- ✅ Multiple containers
- ✅ Lightweight (only ~10KB)
- ✅ Works on all platforms

## 📝 Best Practices

1. **Initialize early**: Call `GetStorage.init()` before `runApp()`
2. **Use named containers**: Separate different types of data
3. **Handle null values**: Always provide default values when reading
4. **Don't store sensitive data**: Use flutter_secure_storage for sensitive data
5. **Clear on logout**: Call `box.erase()` when user logs out
6. **Use with GetX**: Combine with GetX controllers for reactive storage

## 🆚 Comparison

| Feature | Get Storage | SharedPreferences | Hive |
|---------|-------------|-------------------|------|
| Speed | ⚡⚡⚡ | ⚡ | ⚡⚡ |
| Size | 10KB | 50KB | 1.5MB |
| Async | No | Yes | Yes |
| Type Safe | No | No | Yes |
| Easy to use | ⭐⭐⭐ | ⭐⭐ | ⭐⭐ |

## 📚 Resources

- [Get Storage Package](https://pub.dev/packages/get_storage)
- [GitHub Repository](https://github.com/jonataslaw/get_storage)
- [GetX Documentation](https://pub.dev/packages/get)

## ⚠️ Note

Get Storage is a separate package and needs to be installed separately. It's not included in the main GetX package.
