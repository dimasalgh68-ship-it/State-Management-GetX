import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/unique_id_page.dart';
import 'pages/lifecycle_page.dart';
import 'pages/workers_page.dart';
import 'pages/navigation_page.dart';
import 'pages/dynamic_url_page.dart';
import 'pages/snackbar_dialog_page.dart';
import 'pages/dependency_page.dart';
import 'pages/bindings_page.dart';
import 'pages/advanced_features_page.dart';
import 'pages/get_cli_page.dart';
import 'translations/app_translations.dart';
import 'bindings/home_binding.dart';

void main() {
  // Initialize bindings
  InitialBinding().dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GetX State Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light,
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      translations: AppTranslations(),
      home: const HomePage(),
      // Named Routes with Dynamic Parameters
      getPages: [
        GetPage(name: '/navigation', page: () => const NavigationPage()),
        GetPage(name: '/second', page: () => SecondPage(title: Get.arguments ?? 'Second Page')),
        GetPage(name: '/dynamic-url', page: () => const DynamicUrlPage()),
        // Dynamic URL Routes
        GetPage(name: '/user/:id', page: () => const UserDetailPage()),
        GetPage(name: '/product/:productId/review/:reviewId', page: () => const ProductReviewPage()),
        GetPage(name: '/search', page: () => const SearchPage()),
        GetPage(name: '/blog/:postId', page: () => const BlogPostPage()),
        // Bindings Routes
        GetPage(
          name: '/binding-home',
          page: () => const BindingHomePage(),
          binding: HomeBinding(),
        ),
        GetPage(
          name: '/binding-product',
          page: () => const BindingProductPage(),
          binding: ProductBinding(),
        ),
      ],
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('GetX State Management'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Pilih Demo:',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              
              // Card untuk Unique ID
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.fingerprint, size: 40, color: Colors.blue),
                  title: const Text('Unique ID Demo', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('GetBuilder dengan ID spesifik'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const UniqueIdPage()),
                ),
              ),

              // Card untuk Lifecycle
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.refresh, size: 40, color: Colors.green),
                  title: const Text('Lifecycle Demo', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('onInit, onReady, onClose'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const LifecyclePage()),
                ),
              ),

              // Card untuk Workers
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.work, size: 40, color: Colors.orange),
                  title: const Text('Workers Demo', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('ever, once, debounce, interval'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const WorkersPage()),
                ),
              ),

              // Card untuk Navigation
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.navigation, size: 40, color: Colors.purple),
                  title: const Text('Navigation Demo', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('Get.to, Get.back, Dialog, BottomSheet'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const NavigationPage()),
                ),
              ),

              // Card untuk Dynamic URL
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.link, size: 40, color: Colors.indigo),
                  title: const Text('Dynamic URL Demo', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('Route parameters & query strings'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const DynamicUrlPage()),
                ),
              ),

              // Card untuk SnackBar, Dialog & BottomSheet
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.notifications_active, size: 40, color: Colors.teal),
                  title: const Text('SnackBar, Dialog & BottomSheet', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('UI components tanpa BuildContext'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const SnackbarDialogPage()),
                ),
              ),

              // Card untuk Dependency Management
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.account_tree, size: 40, color: Colors.deepOrange),
                  title: const Text('Dependency Management', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('Get.put, lazyPut, putAsync, create'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const DependencyPage()),
                ),
              ),

              // Card untuk Bindings
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.link, size: 40, color: Colors.deepPurple),
                  title: const Text('Bindings Demo', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('Organize dependencies per route'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const BindingsPage()),
                ),
              ),

              // Card untuk Advanced Features
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.star, size: 40, color: Colors.amber),
                  title: const Text('Advanced Features', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('Translations, Theme, GetConnect, Utils'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const AdvancedFeaturesPage()),
                ),
              ),

              // Card untuk Get CLI
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListTile(
                  leading: const Icon(Icons.terminal, size: 40, color: Colors.blueGrey),
                  title: const Text('Get CLI', style: TextStyle(fontSize: 18)),
                  subtitle: const Text('Command line tools & code generation'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.to(() => const GetCliPage()),
                ),
              ),

              const SizedBox(height: 40),
              
              // Info
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '💡 Tips:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 5),
                    Text('• Unique ID: Update widget tertentu saja'),
                    Text('• Lifecycle: Kelola inisialisasi & cleanup'),
                    Text('• Workers: Reaksi otomatis pada perubahan'),
                    Text('• Navigation: Navigasi tanpa BuildContext'),
                    Text('• Dynamic URL: Parameter dinamis di routes'),
                    Text('• SnackBar/Dialog: UI components tanpa context'),
                    Text('• Dependency: Berbagai cara inject dependencies'),
                    Text('• Bindings: Organize dependencies per route'),
                    Text('• Advanced: Translations, Theme, GetConnect'),
                    Text('• Get CLI: Code generation tools'),
                    Text('• Cek console untuk log lifecycle & workers'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
