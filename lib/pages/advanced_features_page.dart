import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvancedFeaturesPage extends StatelessWidget {
  const AdvancedFeaturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Features'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildFeatureCard(
            'Translations',
            'Multi-language support',
            Icons.translate,
            Colors.blue,
            () => Get.to(() => const TranslationsPage()),
          ),
          _buildFeatureCard(
            'Theme',
            'Dark/Light mode switching',
            Icons.palette,
            Colors.purple,
            () => Get.to(() => const ThemePage()),
          ),
          _buildFeatureCard(
            'GetConnect',
            'HTTP requests made easy',
            Icons.cloud,
            Colors.teal,
            () => Get.to(() => const GetConnectPage()),
          ),
          _buildFeatureCard(
            'GetUtils',
            'Utility functions',
            Icons.build,
            Colors.orange,
            () => Get.to(() => const GetUtilsPage()),
          ),
          _buildFeatureCard(
            'StateMixin',
            'State management with status',
            Icons.layers,
            Colors.green,
            () => Get.to(() => const StateMixinPage()),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, size: 40, color: color),
        title: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}

// Translations Page
class TranslationsPage extends StatelessWidget {
  const TranslationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('translations'.tr),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(Icons.translate, size: 60, color: Colors.blue),
                    const SizedBox(height: 10),
                    Text(
                      'welcome'.tr,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'greeting'.trParams({'name': 'User', 'count': '5'}),
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            Text(
              'change_language'.tr,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: () {
                Get.updateLocale(const Locale('en', 'US'));
                Get.snackbar('Language', 'Changed to English');
              },
              icon: const Icon(Icons.flag),
              label: Text('english'.tr),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: () {
                Get.updateLocale(const Locale('id', 'ID'));
                Get.snackbar('Bahasa', 'Diubah ke Bahasa Indonesia');
              },
              icon: const Icon(Icons.flag),
              label: Text('indonesian'.tr),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: () {
                Get.updateLocale(const Locale('es', 'ES'));
                Get.snackbar('Idioma', 'Cambiado a Español');
              },
              icon: const Icon(Icons.flag),
              label: Text('spanish'.tr),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 30),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '💡 Cara Menggunakan:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text("• 'hello'.tr - Simple translation"),
                  const Text("• 'greeting'.trParams({...}) - With parameters"),
                  const Text('• Get.updateLocale() - Change language'),
                  const SizedBox(height: 10),
                  Text(
                    'Current Locale: ${Get.locale?.languageCode}_${Get.locale?.countryCode}',
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Theme Page
class ThemePage extends StatelessWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Switching'),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Get.isDarkMode ? Colors.grey.shade800 : Colors.purple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(
                      Get.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      size: 60,
                      color: Get.isDarkMode ? Colors.yellow : Colors.purple,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      Get.isDarkMode ? 'Dark Mode Active' : 'Light Mode Active',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            ElevatedButton.icon(
              onPressed: () {
                Get.changeTheme(ThemeData.light());
                Get.snackbar('Theme', 'Changed to Light Mode');
              },
              icon: const Icon(Icons.light_mode),
              label: const Text('Light Mode'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: () {
                Get.changeTheme(ThemeData.dark());
                Get.snackbar('Theme', 'Changed to Dark Mode');
              },
              icon: const Icon(Icons.dark_mode),
              label: const Text('Dark Mode'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: () {
                Get.changeThemeMode(
                  Get.isDarkMode ? ThemeMode.light : ThemeMode.dark
                );
              },
              icon: const Icon(Icons.brightness_6),
              label: const Text('Toggle Theme'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 30),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 Theme Methods:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text('• Get.changeTheme() - Change theme'),
                  Text('• Get.changeThemeMode() - Toggle theme mode'),
                  Text('• Get.isDarkMode - Check current theme'),
                  Text('• Get.theme - Get current theme data'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// GetConnect Page
class GetConnectPage extends StatefulWidget {
  const GetConnectPage({super.key});

  @override
  State<GetConnectPage> createState() => _GetConnectPageState();
}

class _GetConnectPageState extends State<GetConnectPage> {
  final _apiProvider = ApiProvider();
  Map<String, dynamic>? _userData;
  bool _isLoading = false;

  Future<void> _fetchUser() async {
    setState(() => _isLoading = true);
    try {
      final response = await _apiProvider.getUser(1);
      setState(() {
        _userData = response.body;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetConnect Demo'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '☁️ GetConnect',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text('GetConnect adalah HTTP client bawaan GetX untuk API requests.'),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _fetchUser,
              icon: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.download),
              label: Text(_isLoading ? 'Loading...' : 'Fetch User Data'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 20),
            
            if (_userData != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'User Data:',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text('ID: ${_userData!['id']}'),
                      Text('Name: ${_userData!['name']}'),
                      Text('Email: ${_userData!['email']}'),
                      Text('Username: ${_userData!['username']}'),
                    ],
                  ),
                ),
              ),
            
            const SizedBox(height: 20),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 GetConnect Features:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text('• GET, POST, PUT, DELETE requests'),
                  Text('• Automatic JSON parsing'),
                  Text('• Interceptors support'),
                  Text('• Authentication headers'),
                  Text('• Timeout configuration'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ApiProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://jsonplaceholder.typicode.com';
    httpClient.timeout = const Duration(seconds: 10);
    
    // Interceptor
    httpClient.addRequestModifier<dynamic>((request) {
      print('🌐 Request: ${request.method} ${request.url}');
      return request;
    });
    
    httpClient.addResponseModifier((request, response) {
      print('✅ Response: ${response.statusCode}');
      return response;
    });
  }

  Future<Response> getUser(int id) => get('/users/$id');
  Future<Response> getUsers() => get('/users');
  Future<Response> createPost(Map<String, dynamic> data) => post('/posts', data);
}

// GetUtils Page
class GetUtilsPage extends StatelessWidget {
  const GetUtilsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetUtils Demo'),
        backgroundColor: Colors.orange,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildUtilCard(
            'Email Validation',
            'test@example.com',
            GetUtils.isEmail('test@example.com'),
          ),
          _buildUtilCard(
            'Phone Validation',
            '+1234567890',
            GetUtils.isPhoneNumber('+1234567890'),
          ),
          _buildUtilCard(
            'URL Validation',
            'https://getx.site',
            GetUtils.isURL('https://getx.site'),
          ),
          _buildUtilCard(
            'Numeric Check',
            '12345',
            GetUtils.isNum('12345'),
          ),
          _buildUtilCard(
            'Palindrome Check',
            'radar',
            _isPalindrome('radar'),
          ),
          
          const SizedBox(height: 20),
          
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '💡 GetUtils Methods:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text('• isEmail() - Email validation'),
                const Text('• isPhoneNumber() - Phone validation'),
                const Text('• isURL() - URL validation'),
                const Text('• isNum() - Numeric check'),
                const Text('• isPalindrome() - Palindrome check'),
                const Text('• isCaseInsensitiveContains() - String contains'),
                const Text('• capitalize() - Capitalize first letter'),
                const Text('• capitalizeFirst() - Capitalize first word'),
                const SizedBox(height: 10),
                Text(
                  'Platform: ${GetPlatform.isAndroid ? 'Android' : GetPlatform.isIOS ? 'iOS' : GetPlatform.isWeb ? 'Web' : 'Desktop'}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUtilCard(String title, String value, bool result) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(title),
        subtitle: Text(value),
        trailing: Icon(
          result ? Icons.check_circle : Icons.cancel,
          color: result ? Colors.green : Colors.red,
          size: 30,
        ),
      ),
    );
  }

  bool _isPalindrome(String text) {
    String cleaned = text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleaned == cleaned.split('').reversed.join('');
  }
}

// StateMixin Page
class StateMixinPage extends StatelessWidget {
  const StateMixinPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StateMixinController());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('StateMixin Demo'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📊 StateMixin',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text('StateMixin mengelola state dengan status: loading, success, error, empty.'),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            ElevatedButton(
              onPressed: controller.loadData,
              child: const Text('Load Data (Success)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.loadDataWithError,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Load Data (Error)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.loadEmptyData,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: const Text('Load Data (Empty)'),
            ),
            
            const SizedBox(height: 20),
            
            Expanded(
              child: controller.obx(
                (data) => ListView.builder(
                  itemCount: data?.length ?? 0,
                  itemBuilder: (context, index) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      title: Text(data![index]),
                    ),
                  ),
                ),
                onLoading: const Center(child: CircularProgressIndicator()),
                onError: (error) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, size: 60, color: Colors.red),
                      const SizedBox(height: 10),
                      Text(error ?? 'Unknown error'),
                    ],
                  ),
                ),
                onEmpty: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox, size: 60, color: Colors.grey),
                      SizedBox(height: 10),
                      Text('No data available'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StateMixinController extends GetxController with StateMixin<List<String>> {
  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  void loadData() async {
    change(null, status: RxStatus.loading());
    await Future.delayed(const Duration(seconds: 2));
    change(['Item 1', 'Item 2', 'Item 3'], status: RxStatus.success());
  }

  void loadDataWithError() async {
    change(null, status: RxStatus.loading());
    await Future.delayed(const Duration(seconds: 2));
    change(null, status: RxStatus.error('Failed to load data'));
  }

  void loadEmptyData() async {
    change(null, status: RxStatus.loading());
    await Future.delayed(const Duration(seconds: 2));
    change(null, status: RxStatus.empty());
  }
}
