import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('GetX Navigation'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: Colors.purple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🚀 GetX Navigation',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    const Text('Navigasi tanpa BuildContext!'),
                    const SizedBox(height: 5),
                    Text(
                      'Gunakan Get.to(), Get.back(), dll',
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Basic Navigation
            _buildSectionTitle('Basic Navigation'),
            _buildNavigationCard(
              title: 'Get.to()',
              description: 'Navigasi ke halaman baru',
              color: Colors.blue,
              icon: Icons.arrow_forward,
              onTap: () {
                Get.to(() => const SecondPage(title: 'Get.to()'));
              },
            ),
            _buildNavigationCard(
              title: 'Get.toNamed()',
              description: 'Navigasi dengan named routes',
              color: Colors.blue,
              icon: Icons.route,
              onTap: () {
                Get.toNamed('/second', arguments: 'Get.toNamed()');
              },
            ),
            _buildNavigationCard(
              title: 'Get.off()',
              description: 'Replace halaman saat ini',
              color: Colors.orange,
              icon: Icons.swap_horiz,
              onTap: () {
                Get.off(() => const SecondPage(title: 'Get.off() - Tidak bisa back'));
              },
            ),
            _buildNavigationCard(
              title: 'Get.offAll()',
              description: 'Hapus semua halaman sebelumnya',
              color: Colors.red,
              icon: Icons.clear_all,
              onTap: () {
                Get.offAll(() => const SecondPage(title: 'Get.offAll() - Clear stack'));
              },
            ),

            const SizedBox(height: 20),
            _buildSectionTitle('Advanced Navigation'),
            
            _buildNavigationCard(
              title: 'Get.back()',
              description: 'Kembali ke halaman sebelumnya',
              color: Colors.grey,
              icon: Icons.arrow_back,
              onTap: () {
                Get.back();
              },
            ),
            _buildNavigationCard(
              title: 'Get.until()',
              description: 'Kembali sampai kondisi terpenuhi',
              color: Colors.purple,
              icon: Icons.fast_rewind,
              onTap: () {
                Get.to(() => const ThirdPage());
              },
            ),

            const SizedBox(height: 20),
            _buildSectionTitle('Dialog & BottomSheet'),
            
            _buildNavigationCard(
              title: 'Get.dialog()',
              description: 'Tampilkan dialog',
              color: Colors.teal,
              icon: Icons.message,
              onTap: () {
                Get.dialog(
                  AlertDialog(
                    title: const Text('GetX Dialog'),
                    content: const Text('Dialog tanpa context!'),
                    actions: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
            _buildNavigationCard(
              title: 'Get.bottomSheet()',
              description: 'Tampilkan bottom sheet',
              color: Colors.indigo,
              icon: Icons.vertical_align_bottom,
              onTap: () {
                Get.bottomSheet(
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'GetX Bottom Sheet',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () => Get.back(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            _buildNavigationCard(
              title: 'Get.snackbar()',
              description: 'Tampilkan snackbar',
              color: Colors.green,
              icon: Icons.notifications,
              onTap: () {
                Get.snackbar(
                  'GetX Snackbar',
                  'Snackbar tanpa context!',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 2),
                );
              },
            ),

            const SizedBox(height: 20),
            _buildSectionTitle('Passing Data'),
            
            _buildNavigationCard(
              title: 'Send Data',
              description: 'Kirim data ke halaman lain',
              color: Colors.pink,
              icon: Icons.send,
              onTap: () {
                Get.to(
                  () => const SecondPage(title: 'Received Data'),
                  arguments: {'name': 'John Doe', 'age': 25},
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildNavigationCard({
    required String title,
    required String description,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

// Second Page
class SecondPage extends StatelessWidget {
  final String title;
  
  const SecondPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // Get arguments
    final args = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 80, color: Colors.green),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              if (args != null) ...[
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Data yang diterima:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(args.toString()),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
              ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Get.back()'),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () {
                  Get.to(() => const ThirdPage());
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Go to Third Page'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Third Page
class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text('Third Page'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.layers, size: 80, color: Colors.orange),
              const SizedBox(height: 20),
              const Text(
                'Third Page',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Get.back()'),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () {
                  // Kembali sampai halaman NavigationPage
                  Get.until((route) => route.settings.name == '/navigation' || !route.isFirst);
                },
                icon: const Icon(Icons.fast_rewind),
                label: const Text('Get.until() - Back to Navigation'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () {
                  // Kembali ke home
                  Get.offAll(() => const NavigationPage());
                },
                icon: const Icon(Icons.home),
                label: const Text('Get.offAll() - Back to Home'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
