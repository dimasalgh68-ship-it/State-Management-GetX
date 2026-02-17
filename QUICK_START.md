# GetX Quick Start Guide

Panduan cepat untuk memulai dengan GetX State Management.

## 🚀 Installation

1. Add GetX to `pubspec.yaml`:
```yaml
dependencies:
  get: ^4.6.6
```

2. Run:
```bash
flutter pub get
```

## 📱 Basic Setup

### 1. Change MaterialApp to GetMaterialApp

```dart
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(  // ← Change this
      home: HomePage(),
    );
  }
}
```

## 🎯 Core Concepts

### 1. Reactive State Management

```dart
// Controller
class CounterController extends GetxController {
  var count = 0.obs;  // ← Observable variable
  
  void increment() => count++;
}

// View
class HomePage extends StatelessWidget {
  final controller = Get.put(CounterController());
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(() => Text('${controller.count}')),  // ← Auto update
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
```

### 2. Navigation (No BuildContext!)

```dart
// Navigate to new page
Get.to(NextPage());

// Navigate back
Get.back();

// Navigate with name
Get.toNamed('/home');

// Replace current page
Get.off(NextPage());

// Clear all and go to page
Get.offAll(HomePage());
```

### 3. SnackBar, Dialog, BottomSheet

```dart
// SnackBar
Get.snackbar('Title', 'Message');

// Dialog
Get.defaultDialog(
  title: 'Alert',
  middleText: 'This is a dialog',
);

// BottomSheet
Get.bottomSheet(
  Container(
    child: Text('This is a bottom sheet'),
  ),
);
```

### 4. Dependency Injection

```dart
// Put (instant)
Get.put(Controller());

// Lazy Put (when first used)
Get.lazyPut(() => Controller());

// Find
final controller = Get.find<Controller>();
```

## 📝 Common Patterns

### Pattern 1: Simple Counter

```dart
class CounterController extends GetxController {
  var count = 0.obs;
  void increment() => count++;
}

class CounterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController());
    
    return Scaffold(
      appBar: AppBar(title: Text('Counter')),
      body: Center(
        child: Obx(() => Text(
          '${controller.count}',
          style: TextStyle(fontSize: 48),
        )),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
```

### Pattern 2: Form with Validation

```dart
class LoginController extends GetxController {
  var email = ''.obs;
  var password = ''.obs;
  var isLoading = false.obs;
  
  bool get isValid => 
    GetUtils.isEmail(email.value) && 
    password.value.length >= 6;
  
  Future<void> login() async {
    if (!isValid) {
      Get.snackbar('Error', 'Invalid credentials');
      return;
    }
    
    isLoading.value = true;
    // API call here
    await Future.delayed(Duration(seconds: 2));
    isLoading.value = false;
    
    Get.offAll(HomePage());
  }
}

class LoginPage extends StatelessWidget {
  final controller = Get.put(LoginController());
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              onChanged: (value) => controller.email.value = value,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextField(
              onChanged: (value) => controller.password.value = value,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            SizedBox(height: 20),
            Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value 
                ? null 
                : controller.login,
              child: controller.isLoading.value
                ? CircularProgressIndicator()
                : Text('Login'),
            )),
          ],
        ),
      ),
    );
  }
}
```

### Pattern 3: API Integration

```dart
class ApiProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://api.example.com';
    httpClient.timeout = Duration(seconds: 10);
  }
  
  Future<Response> getUsers() => get('/users');
  Future<Response> getUser(int id) => get('/users/$id');
  Future<Response> createUser(Map data) => post('/users', data);
}

class UserController extends GetxController {
  final api = ApiProvider();
  var users = <User>[].obs;
  var isLoading = false.obs;
  
  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }
  
  Future<void> fetchUsers() async {
    isLoading.value = true;
    final response = await api.getUsers();
    if (response.statusCode == 200) {
      users.value = (response.body as List)
        .map((json) => User.fromJson(json))
        .toList();
    }
    isLoading.value = false;
  }
}
```

### Pattern 4: Bindings for Routes

```dart
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => UserController());
  }
}

// In main.dart
GetMaterialApp(
  getPages: [
    GetPage(
      name: '/home',
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
  ],
)
```

## 🎨 Styling Tips

### Custom SnackBar
```dart
Get.snackbar(
  'Title',
  'Message',
  snackPosition: SnackPosition.TOP,
  backgroundColor: Colors.blue,
  colorText: Colors.white,
  icon: Icon(Icons.info, color: Colors.white),
  duration: Duration(seconds: 3),
);
```

### Custom Dialog
```dart
Get.dialog(
  Dialog(
    child: Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, size: 60, color: Colors.green),
          SizedBox(height: 20),
          Text('Success!', style: TextStyle(fontSize: 24)),
          SizedBox(height: 10),
          Text('Operation completed successfully'),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Get.back(),
            child: Text('OK'),
          ),
        ],
      ),
    ),
  ),
);
```

## 🔥 Pro Tips

1. **Use `.obs` for reactive variables**
   ```dart
   var count = 0.obs;  // ✅ Good
   int count = 0;      // ❌ Not reactive
   ```

2. **Use Obx for simple reactive widgets**
   ```dart
   Obx(() => Text('${controller.count}'))  // ✅ Simple
   ```

3. **Use GetBuilder for complex widgets**
   ```dart
   GetBuilder<Controller>(
     builder: (controller) => ComplexWidget()
   )
   ```

4. **Always dispose in onClose()**
   ```dart
   @override
   void onClose() {
     textController.dispose();
     super.onClose();
   }
   ```

5. **Use Get.find() to reuse controllers**
   ```dart
   final controller = Get.find<MyController>();
   ```

6. **Use Bindings for better organization**
   - Separate dependencies per route
   - Auto dispose when route is closed

7. **Use GetConnect for API calls**
   - Built-in interceptors
   - Automatic JSON parsing
   - Easy error handling

## 📚 Next Steps

1. Explore the demo app in this project
2. Read [IMPLEMENTATION_SUMMARY.md](IMPLEMENTATION_SUMMARY.md)
3. Check [GET_STORAGE_GUIDE.md](GET_STORAGE_GUIDE.md) for local storage
4. Visit [GetX Documentation](https://pub.dev/packages/get)

## 🆘 Common Issues

### Issue: Controller not found
```dart
// ❌ Wrong
final controller = Get.find<MyController>();

// ✅ Correct - Put first
Get.put(MyController());
final controller = Get.find<MyController>();
```

### Issue: UI not updating
```dart
// ❌ Wrong
var count = 0;

// ✅ Correct
var count = 0.obs;
```

### Issue: Memory leak
```dart
// ✅ Always dispose
@override
void onClose() {
  // Dispose controllers, streams, etc.
  super.onClose();
}
```

## 🎯 Cheat Sheet

| Task | Code |
|------|------|
| Observable | `var x = 0.obs;` |
| Update UI | `Obx(() => Text('$x'))` |
| Navigate | `Get.to(Page())` |
| Back | `Get.back()` |
| SnackBar | `Get.snackbar('Title', 'Msg')` |
| Dialog | `Get.defaultDialog(...)` |
| Inject | `Get.put(Controller())` |
| Find | `Get.find<Controller>()` |
| Theme | `Get.changeTheme(...)` |
| Locale | `Get.updateLocale(...)` |

---

**Ready to build amazing apps with GetX! 🚀**
