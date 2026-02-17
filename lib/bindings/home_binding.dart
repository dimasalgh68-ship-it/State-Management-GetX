import 'package:get/get.dart';
import '../controllers/binding_controllers.dart';

// Binding untuk Home Page
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    print('🔗 HomeBinding - Injecting dependencies');
    
    // Inject multiple controllers
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => UserController());
    Get.lazyPut(() => SettingsController());
  }
}

// Binding untuk Product Page
class ProductBinding extends Bindings {
  @override
  void dependencies() {
    print('🔗 ProductBinding - Injecting dependencies');
    
    Get.lazyPut(() => ProductController());
    Get.lazyPut(() => CartController());
  }
}

// Initial Binding - dipanggil saat app start
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    print('🔗 InitialBinding - App started');
    
    // Services yang dibutuhkan di seluruh app
    Get.put(AuthService(), permanent: true);
    Get.put(ThemeService(), permanent: true);
  }
}
