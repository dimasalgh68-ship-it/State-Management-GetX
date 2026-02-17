import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class GetCliPage extends StatelessWidget {
  const GetCliPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get CLI'),
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeaderCard(),
          const SizedBox(height: 20),
          
          _buildSectionTitle('📦 Installation'),
          _buildCommandCard(
            'Install Get CLI',
            'dart pub global activate get_cli',
            'Install Get CLI globally',
          ),
          
          const SizedBox(height: 20),
          _buildSectionTitle('🚀 Create New Project'),
          _buildCommandCard(
            'Create Project',
            'get create project',
            'Create a new Flutter project with GetX',
          ),
          _buildCommandCard(
            'Create Project with Name',
            'get create project:my_app',
            'Create project with specific name',
          ),
          
          const SizedBox(height: 20),
          _buildSectionTitle('📄 Generate Files'),
          _buildCommandCard(
            'Generate Page',
            'get create page:home',
            'Create page with controller and binding',
          ),
          _buildCommandCard(
            'Generate Controller',
            'get create controller:user',
            'Create controller only',
          ),
          _buildCommandCard(
            'Generate View',
            'get create view:profile',
            'Create view only',
          ),
          _buildCommandCard(
            'Generate Provider',
            'get create provider:api',
            'Create API provider with GetConnect',
          ),
          
          const SizedBox(height: 20),
          _buildSectionTitle('🏗️ Project Structure'),
          _buildStructureCard(),
          
          const SizedBox(height: 20),
          _buildSectionTitle('⚙️ Other Commands'),
          _buildCommandCard(
            'Install Package',
            'get install',
            'Install dependencies from pubspec.yaml',
          ),
          _buildCommandCard(
            'Remove Package',
            'get remove package_name',
            'Remove package from project',
          ),
          _buildCommandCard(
            'Update GetX',
            'get update',
            'Update GetX to latest version',
          ),
          _buildCommandCard(
            'Help',
            'get help',
            'Show all available commands',
          ),
          
          const SizedBox(height: 20),
          _buildSectionTitle('🎯 Best Practices'),
          _buildBestPracticesCard(),
          
          const SizedBox(height: 20),
          _buildSectionTitle('📚 Resources'),
          _buildResourcesCard(),
        ],
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade700, Colors.blueGrey.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.terminal, size: 50, color: Colors.white),
          SizedBox(height: 10),
          Text(
            'Get CLI',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Command Line Interface untuk GetX\nMempercepat development dengan code generation',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  Widget _buildCommandCard(String title, String command, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      command,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        color: Colors.greenAccent,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 18, color: Colors.white70),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: command));
                      Get.snackbar(
                        'Copied',
                        'Command copied to clipboard',
                        snackPosition: SnackPosition.BOTTOM,
                        duration: const Duration(seconds: 1),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Text(description, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildStructureCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Project structure created by Get CLI:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '''lib/
├── app/
│   ├── data/
│   │   ├── models/
│   │   └── providers/
│   ├── modules/
│   │   └── home/
│   │       ├── bindings/
│   │       ├── controllers/
│   │       └── views/
│   └── routes/
│       ├── app_pages.dart
│       └── app_routes.dart
└── main.dart''',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBestPracticesCard() {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Best Practices',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildBulletPoint('Gunakan Get CLI untuk konsistensi struktur project'),
            _buildBulletPoint('Generate page dengan binding untuk dependency management'),
            _buildBulletPoint('Gunakan provider untuk API calls dengan GetConnect'),
            _buildBulletPoint('Ikuti naming convention: snake_case untuk files'),
            _buildBulletPoint('Organize code by feature (modules)'),
            _buildBulletPoint('Gunakan routes untuk navigation management'),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _buildResourcesCard() {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.book, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Resources',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildResourceLink('Official Docs', 'https://pub.dev/packages/get_cli'),
            _buildResourceLink('GetX Package', 'https://pub.dev/packages/get'),
            _buildResourceLink('GitHub', 'https://github.com/jonataslaw/get_cli'),
            _buildResourceLink('GetX Site', 'https://getx.site'),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceLink(String title, String url) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {
          Clipboard.setData(ClipboardData(text: url));
          Get.snackbar(
            'Copied',
            'URL copied to clipboard',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 1),
          );
        },
        child: Row(
          children: [
            const Icon(Icons.link, size: 16, color: Colors.blue),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const Icon(Icons.copy, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
