import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/lifecycle_controller.dart';

class LifecyclePage extends StatelessWidget {
  const LifecyclePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put - Controller tetap di memori sampai dihapus manual
    // Get.lazyPut - Controller dibuat saat pertama kali digunakan
    // Get.putAsync - Untuk async initialization
    
    final controller = Get.put(LifecycleController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('GetX Lifecycle'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Lifecycle Methods Demo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'Cek console untuk melihat lifecycle:',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🟢 onInit() - Saat controller dibuat'),
                  SizedBox(height: 5),
                  Text('🟡 onReady() - Setelah widget di-render'),
                  SizedBox(height: 5),
                  Text('🔴 onClose() - Saat controller dihancurkan'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            GetBuilder<LifecycleController>(
              builder: (c) {
                return Text(
                  'Count: ${c.count}',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                );
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: controller.increment,
              icon: const Icon(Icons.add),
              label: const Text('Increment'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Get.delete<LifecycleController>();
                Get.snackbar(
                  'Controller Deleted',
                  'onClose() dipanggil - Cek console',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              icon: const Icon(Icons.delete),
              label: const Text('Delete Controller'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
