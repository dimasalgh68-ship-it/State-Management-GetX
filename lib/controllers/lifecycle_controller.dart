import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class LifecycleController extends GetxController {
  int count = 0;

  // 1. onInit - Dipanggil pertama kali saat controller dibuat
  @override
  void onInit() {
    super.onInit();
    debugPrint('🟢 onInit: Controller diinisialisasi');
    // Cocok untuk: API calls, listeners, dll
  }

  // 2. onReady - Dipanggil setelah widget selesai di-render
  @override
  void onReady() {
    super.onReady();
    debugPrint('🟡 onReady: Widget sudah siap di layar');
    // Cocok untuk: Snackbar, Dialog, Navigation setelah build
  }

  // 3. onClose - Dipanggil saat controller dihapus dari memori
  @override
  void onClose() {
    debugPrint('🔴 onClose: Controller akan dihancurkan');
    // Cocok untuk: Dispose listeners, close streams, dll
    super.onClose();
  }

  void increment() {
    count++;
    update();
    debugPrint('✅ Count: $count');
  }
}
