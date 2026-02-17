import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class WorkersController extends GetxController {
  // Observable variables
  var count = 0.obs;
  var name = ''.obs;
  var isLoading = false.obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    
    // 1. ever() - Dipanggil setiap kali variable berubah
    ever(count, (value) {
      debugPrint('🔵 ever: Count berubah menjadi $value');
      if (value == 10) {
        Get.snackbar('Milestone!', 'Count mencapai 10!',
            snackPosition: SnackPosition.BOTTOM);
      }
    });

    // 2. once() - Dipanggil hanya sekali saat variable pertama kali berubah
    once(name, (value) {
      debugPrint('🟢 once: Name diisi pertama kali: $value');
      Get.snackbar('Welcome!', 'Halo $value!',
          snackPosition: SnackPosition.BOTTOM);
    });

    // 3. debounce() - Dipanggil setelah user berhenti mengetik (delay)
    // Cocok untuk search, API calls
    debounce(
      searchQuery,
      (value) {
        debugPrint('🟡 debounce: Searching for "$value"');
        if (value.isNotEmpty) {
          Get.snackbar('Searching...', 'Query: $value',
              snackPosition: SnackPosition.BOTTOM, duration: const Duration(seconds: 1));
        }
      },
      time: const Duration(milliseconds: 800),
    );

    // 4. interval() - Dipanggil dengan interval tertentu selama variable berubah
    // Cocok untuk auto-save
    interval(
      isLoading,
      (value) {
        debugPrint('🟣 interval: Loading status = $value');
      },
      time: const Duration(seconds: 1),
    );
  }

  void increment() {
    count++;
  }

  void decrement() {
    if (count > 0) count--;
  }

  void updateName(String newName) {
    name.value = newName;
  }

  void toggleLoading() {
    isLoading.value = !isLoading.value;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }

  void reset() {
    count.value = 0;
    name.value = '';
    isLoading.value = false;
    searchQuery.value = '';
  }
}
