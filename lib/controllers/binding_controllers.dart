import 'package:get/get.dart';

// Services
class AuthService extends GetxService {
  final isLoggedIn = false.obs;
  
  @override
  void onInit() {
    print('🔐 AuthService initialized');
    super.onInit();
  }
}

class ThemeService extends GetxService {
  final isDarkMode = false.obs;
  
  void toggleTheme() => isDarkMode.value = !isDarkMode.value;
  
  @override
  void onInit() {
    print('🎨 ThemeService initialized');
    super.onInit();
  }
}

// Controllers for HomeBinding
class HomeController extends GetxController {
  final title = 'Home Page'.obs;
  
  @override
  void onInit() {
    print('🏠 HomeController initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('🏠 HomeController closed');
    super.onClose();
  }
}

class UserController extends GetxController {
  final userName = 'John Doe'.obs;
  
  @override
  void onInit() {
    print('👤 UserController initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('👤 UserController closed');
    super.onClose();
  }
}

class SettingsController extends GetxController {
  final notifications = true.obs;
  
  void toggleNotifications() => notifications.value = !notifications.value;
  
  @override
  void onInit() {
    print('⚙️ SettingsController initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('⚙️ SettingsController closed');
    super.onClose();
  }
}

// Controllers for ProductBinding
class ProductController extends GetxController {
  final products = <String>[].obs;
  
  @override
  void onInit() {
    print('📦 ProductController initialized');
    loadProducts();
    super.onInit();
  }
  
  void loadProducts() {
    products.value = ['Product 1', 'Product 2', 'Product 3'];
  }
  
  @override
  void onClose() {
    print('📦 ProductController closed');
    super.onClose();
  }
}

class CartController extends GetxController {
  final cartItems = <String>[].obs;
  
  void addToCart(String product) {
    cartItems.add(product);
    Get.snackbar('Added', '$product added to cart');
  }
  
  @override
  void onInit() {
    print('🛒 CartController initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('🛒 CartController closed');
    super.onClose();
  }
}
