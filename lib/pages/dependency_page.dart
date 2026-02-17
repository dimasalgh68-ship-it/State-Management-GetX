import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dependency_controller.dart';

class DependencyPage extends StatelessWidget {
  const DependencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dependency Management'),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildInfoCard(),
            const SizedBox(height: 20),
            
            // Get.put
            _buildSectionTitle('1. Get.put - Instant Injection'),
            const Text('Controller langsung dibuat saat dipanggil'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const PutDemoPage()),
              child: const Text('Demo Get.put'),
            ),
            
            const SizedBox(height: 20),
            
            // Get.lazyPut
            _buildSectionTitle('2. Get.lazyPut - Lazy Injection'),
            const Text('Controller dibuat hanya saat pertama kali digunakan'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const LazyPutDemoPage()),
              child: const Text('Demo Get.lazyPut'),
            ),
            
            const SizedBox(height: 20),
            
            // Get.putAsync
            _buildSectionTitle('3. Get.putAsync - Async Injection'),
            const Text('Controller dengan inisialisasi async'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const AsyncPutDemoPage()),
              child: const Text('Demo Get.putAsync'),
            ),
            
            const SizedBox(height: 20),
            
            // Get.create
            _buildSectionTitle('4. Get.create - Always New Instance'),
            const Text('Selalu membuat instance baru setiap kali dipanggil'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const CreateDemoPage()),
              child: const Text('Demo Get.create'),
            ),
            
            const SizedBox(height: 20),
            
            // Permanent
            _buildSectionTitle('5. Permanent - Never Delete'),
            const Text('Controller tidak akan dihapus dari memori'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const PermanentDemoPage()),
              child: const Text('Demo Permanent'),
            ),
            
            const SizedBox(height: 20),
            
            // Tag
            _buildSectionTitle('6. Tag - Multiple Instances'),
            const Text('Membuat multiple instances dengan tag berbeda'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const TagDemoPage()),
              child: const Text('Demo Tag'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.deepOrange,
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '💡 Dependency Management',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 8),
          Text('GetX menyediakan berbagai cara untuk inject dependencies:'),
          SizedBox(height: 5),
          Text('• Get.put() - Instant injection'),
          Text('• Get.lazyPut() - Lazy injection'),
          Text('• Get.putAsync() - Async injection'),
          Text('• Get.create() - Factory pattern'),
          Text('• permanent - Never delete'),
          Text('• tag - Multiple instances'),
        ],
      ),
    );
  }
}

// Demo Pages

class PutDemoPage extends StatelessWidget {
  const PutDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put langsung membuat instance
    final controller = Get.put(PutController());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get.put Demo'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Controller dibuat saat Get.put dipanggil',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Obx(() => Text(
              'Count: ${controller.count}',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: controller.increment,
              child: const Text('Increment'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Cek console untuk log lifecycle',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class LazyPutDemoPage extends StatelessWidget {
  const LazyPutDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.lazyPut tidak langsung membuat instance
    Get.lazyPut(() => LazyController());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get.lazyPut Demo'),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Controller belum dibuat sampai Get.find() dipanggil',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Baru dibuat saat pertama kali digunakan
                final controller = Get.find<LazyController>();
                controller.increment();
              },
              child: const Text('Use Controller (akan dibuat)'),
            ),
            const SizedBox(height: 20),
            GetBuilder<LazyController>(
              builder: (controller) => Text(
                'Count: ${controller.count}',
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Cek console - controller dibuat saat pertama kali digunakan',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class AsyncPutDemoPage extends StatelessWidget {
  const AsyncPutDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.putAsync untuk async initialization
    Get.putAsync(() => AsyncController().init());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get.putAsync Demo'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: GetX<AsyncController>(
          builder: (controller) {
            if (!controller.isReady.value) {
              return const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text('Loading async data...'),
                ],
              );
            }
            
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 80, color: Colors.green),
                const SizedBox(height: 20),
                Text(
                  controller.data,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Controller dengan async initialization',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class CreateDemoPage extends StatelessWidget {
  const CreateDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.create selalu membuat instance baru
    Get.create(() => CreateController());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get.create Demo'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Setiap Get.find() membuat instance baru',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            GetBuilder<CreateController>(
              builder: (controller) => Column(
                children: [
                  Text(
                    'Instance ID: ${controller.instanceId}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Count: ${controller.count}',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: controller.increment,
                    child: const Text('Increment'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.off(() => const CreateDemoPage());
              },
              child: const Text('Reload Page (New Instance)'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Cek console - instance ID berbeda setiap reload',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class PermanentDemoPage extends StatelessWidget {
  const PermanentDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // permanent: true membuat controller tidak dihapus
    final controller = Get.put(PermanentController(), permanent: true);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Permanent Demo'),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Controller ini tidak akan dihapus',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Obx(() => Text(
              'Count: ${controller.count}',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: controller.increment,
              child: const Text('Increment'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.off(() => const PermanentDemoPage());
              },
              child: const Text('Reload Page'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Count tetap sama setelah reload karena permanent',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class TagDemoPage extends StatelessWidget {
  const TagDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Membuat multiple instances dengan tag berbeda
    Get.put(TaggedController('A'), tag: 'A');
    Get.put(TaggedController('B'), tag: 'B');
    Get.put(TaggedController('C'), tag: 'C');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tag Demo'),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Multiple instances dengan tag berbeda',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            _buildTaggedCounter('A', Colors.red),
            const SizedBox(height: 20),
            _buildTaggedCounter('B', Colors.green),
            const SizedBox(height: 20),
            _buildTaggedCounter('C', Colors.blue),
            
            const SizedBox(height: 30),
            const Text(
              'Setiap tag memiliki state terpisah',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaggedCounter(String tag, Color color) {
    final controller = Get.find<TaggedController>(tag: tag);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Controller $tag: ',
            style: TextStyle(fontSize: 18, color: color, fontWeight: FontWeight.bold),
          ),
          Obx(() => Text(
            '${controller.count}',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
          )),
          const SizedBox(width: 20),
          ElevatedButton(
            onPressed: controller.increment,
            style: ElevatedButton.styleFrom(backgroundColor: color),
            child: const Text('+'),
          ),
        ],
      ),
    );
  }
}
