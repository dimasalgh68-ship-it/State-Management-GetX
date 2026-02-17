import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/binding_controllers.dart';

class BindingsPage extends StatelessWidget {
  const BindingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bindings Demo'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildInfoCard(),
            const SizedBox(height: 20),
            
            const Text(
              'Apa itu Bindings?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Bindings adalah cara untuk mengorganisir dependency injection. '
              'Semua dependencies untuk suatu route didefinisikan di satu tempat.',
              style: TextStyle(fontSize: 16),
            ),
            
            const SizedBox(height: 30),
            
            const Text(
              'Keuntungan Bindings:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildAdvantageItem('✅ Organisasi kode lebih baik'),
            _buildAdvantageItem('✅ Dependencies terpisah per route'),
            _buildAdvantageItem('✅ Lazy loading otomatis'),
            _buildAdvantageItem('✅ Auto dispose saat route dihapus'),
            _buildAdvantageItem('✅ Mudah di-test'),
            
            const SizedBox(height: 30),
            
            ElevatedButton.icon(
              onPressed: () => Get.toNamed('/binding-home'),
              icon: const Icon(Icons.home),
              label: const Text('Go to Home (with HomeBinding)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: () => Get.toNamed('/binding-product'),
              icon: const Icon(Icons.shopping_bag),
              label: const Text('Go to Product (with ProductBinding)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 30),
            
            const Text(
              'Cek console untuk melihat lifecycle bindings',
              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🔗 Bindings',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 8),
          Text(
            'Bindings mengelola dependencies untuk setiap route. '
            'Controllers otomatis di-inject saat route dibuka dan '
            'di-dispose saat route ditutup.',
          ),
        ],
      ),
    );
  }

  Widget _buildAdvantageItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }
}

// Home Page with HomeBinding
class BindingHomePage extends StatelessWidget {
  const BindingHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Controllers sudah di-inject oleh HomeBinding
    final homeController = Get.find<HomeController>();
    final userController = Get.find<UserController>();
    final settingsController = Get.find<SettingsController>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home with Binding'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(Icons.home, size: 60, color: Colors.blue),
                    const SizedBox(height: 10),
                    Obx(() => Text(
                      homeController.title.value,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    )),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Card(
              child: ListTile(
                leading: const Icon(Icons.person, color: Colors.green),
                title: const Text('User'),
                subtitle: Obx(() => Text(userController.userName.value)),
              ),
            ),
            
            const SizedBox(height: 10),
            
            Card(
              child: ListTile(
                leading: const Icon(Icons.notifications, color: Colors.orange),
                title: const Text('Notifications'),
                trailing: Obx(() => Switch(
                  value: settingsController.notifications.value,
                  onChanged: (_) => settingsController.toggleNotifications(),
                )),
              ),
            ),
            
            const SizedBox(height: 30),
            
            const Text(
              '💡 HomeBinding inject 3 controllers:\n'
              '• HomeController\n'
              '• UserController\n'
              '• SettingsController',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Product Page with ProductBinding
class BindingProductPage extends StatelessWidget {
  const BindingProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Controllers sudah di-inject oleh ProductBinding
    final productController = Get.find<ProductController>();
    final cartController = Get.find<CartController>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product with Binding'),
        backgroundColor: Colors.green,
        actions: [
          Obx(() => Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Cart: ${cartController.cartItems.length}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          )),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: productController.products.length,
              itemBuilder: (context, index) {
                final product = productController.products[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.shopping_bag, color: Colors.green),
                    title: Text(product),
                    trailing: ElevatedButton(
                      onPressed: () => cartController.addToCart(product),
                      child: const Text('Add to Cart'),
                    ),
                  ),
                );
              },
            )),
          ),
          
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade200,
            child: Column(
              children: [
                const Text(
                  '🛒 Cart Items:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Obx(() => cartController.cartItems.isEmpty
                  ? const Text('Cart is empty')
                  : Wrap(
                      spacing: 8,
                      children: cartController.cartItems.map((item) => Chip(
                        label: Text(item),
                        onDeleted: () => cartController.cartItems.remove(item),
                      )).toList(),
                    ),
                ),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '💡 ProductBinding inject 2 controllers:\n'
              '• ProductController\n'
              '• CartController',
              style: TextStyle(color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
