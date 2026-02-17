import 'package:get/get.dart';

// Service untuk demo dependency
class ApiService extends GetxService {
  String get baseUrl => 'https://api.example.com';
  
  Future<ApiService> init() async {
    print('🔧 ApiService initialized');
    await Future.delayed(const Duration(seconds: 1));
    return this;
  }
  
  @override
  void onClose() {
    print('🔧 ApiService closed');
    super.onClose();
  }
}

// Controller dengan Get.put
class PutController extends GetxController {
  final count = 0.obs;
  
  void increment() => count.value++;
  
  @override
  void onInit() {
    print('📦 PutController initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('📦 PutController closed');
    super.onClose();
  }
}

// Controller dengan Get.lazyPut
class LazyController extends GetxController {
  final count = 0.obs;
  
  void increment() => count.value++;
  
  @override
  void onInit() {
    print('💤 LazyController initialized (only when used)');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('💤 LazyController closed');
    super.onClose();
  }
}

// Controller dengan Get.putAsync
class AsyncController extends GetxController {
  final isReady = false.obs;
  String data = '';
  
  Future<AsyncController> init() async {
    print('⏳ AsyncController loading...');
    await Future.delayed(const Duration(seconds: 2));
    data = 'Data loaded from API';
    isReady.value = true;
    print('✅ AsyncController ready');
    return this;
  }
  
  @override
  void onClose() {
    print('⏳ AsyncController closed');
    super.onClose();
  }
}

// Controller dengan Get.create (always creates new instance)
class CreateController extends GetxController {
  final instanceId = DateTime.now().millisecondsSinceEpoch;
  final count = 0.obs;
  
  void increment() => count.value++;
  
  @override
  void onInit() {
    print('🆕 CreateController #$instanceId initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('🆕 CreateController #$instanceId closed');
    super.onClose();
  }
}

// Controller dengan permanent
class PermanentController extends GetxController {
  final count = 0.obs;
  
  void increment() => count.value++;
  
  @override
  void onInit() {
    print('🔒 PermanentController initialized (never deleted)');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('🔒 PermanentController closed');
    super.onClose();
  }
}

// Controller dengan tag
class TaggedController extends GetxController {
  final String tag;
  final count = 0.obs;
  
  TaggedController(this.tag);
  
  void increment() => count.value++;
  
  @override
  void onInit() {
    print('🏷️ TaggedController [$tag] initialized');
    super.onInit();
  }
  
  @override
  void onClose() {
    print('🏷️ TaggedController [$tag] closed');
    super.onClose();
  }
}
