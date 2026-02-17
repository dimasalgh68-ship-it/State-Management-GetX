import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DynamicUrlPage extends StatelessWidget {
  const DynamicUrlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('GetX Dynamic URL'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🔗 Dynamic URL Parameters',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    const Text('Gunakan parameter dinamis di routes seperti web!'),
                    const SizedBox(height: 5),
                    Text(
                      'Contoh: /user/:id atau /product/:id/review/:reviewId',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Single Parameter
            _buildSectionTitle('Single Parameter'),
            _buildDemoCard(
              title: 'User Profile',
              description: 'Route: /user/:id',
              color: Colors.blue,
              icon: Icons.person,
              examples: [
                {'id': '1', 'name': 'John Doe'},
                {'id': '42', 'name': 'Jane Smith'},
                {'id': '999', 'name': 'Bob Wilson'},
              ],
              onTap: (data) {
                Get.toNamed('/user/${data['id']}', arguments: data['name']);
              },
            ),

            const SizedBox(height: 20),
            _buildSectionTitle('Multiple Parameters'),
            
            _buildDemoCard(
              title: 'Product Review',
              description: 'Route: /product/:productId/review/:reviewId',
              color: Colors.green,
              icon: Icons.rate_review,
              examples: [
                {'productId': '101', 'reviewId': '1', 'label': 'Product 101 - Review 1'},
                {'productId': '202', 'reviewId': '5', 'label': 'Product 202 - Review 5'},
                {'productId': '303', 'reviewId': '10', 'label': 'Product 303 - Review 10'},
              ],
              onTap: (data) {
                Get.toNamed('/product/${data['productId']}/review/${data['reviewId']}');
              },
            ),

            const SizedBox(height: 20),
            _buildSectionTitle('Query Parameters'),
            
            _buildDemoCard(
              title: 'Search Results',
              description: 'Route: /search?query=keyword&filter=value',
              color: Colors.orange,
              icon: Icons.search,
              examples: [
                {'query': 'flutter', 'filter': 'recent', 'label': 'Search: flutter (recent)'},
                {'query': 'getx', 'filter': 'popular', 'label': 'Search: getx (popular)'},
                {'query': 'dart', 'filter': 'all', 'label': 'Search: dart (all)'},
              ],
              onTap: (data) {
                Get.toNamed('/search?query=${data['query']}&filter=${data['filter']}');
              },
            ),

            const SizedBox(height: 20),
            _buildSectionTitle('Mixed Parameters'),
            
            _buildDemoCard(
              title: 'Blog Post Comments',
              description: 'Route: /blog/:postId?sort=date&order=desc',
              color: Colors.purple,
              icon: Icons.comment,
              examples: [
                {'postId': '1', 'sort': 'date', 'order': 'desc', 'label': 'Post 1 (date desc)'},
                {'postId': '5', 'sort': 'likes', 'order': 'asc', 'label': 'Post 5 (likes asc)'},
                {'postId': '10', 'sort': 'author', 'order': 'desc', 'label': 'Post 10 (author desc)'},
              ],
              onTap: (data) {
                Get.toNamed('/blog/${data['postId']}?sort=${data['sort']}&order=${data['order']}');
              },
            ),

            const SizedBox(height: 30),

            // Info Box
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.blue),
                      SizedBox(width: 10),
                      Text(
                        'Cara Mengakses Parameter:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _buildInfoItem('Path Parameter', 'Get.parameters[\'id\']'),
                  _buildInfoItem('Query Parameter', 'Get.parameters[\'query\']'),
                  _buildInfoItem('All Parameters', 'Get.parameters'),
                ],
              ),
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

  Widget _buildDemoCard({
    required String title,
    required String description,
    required Color color,
    required IconData icon,
    required List<Map<String, String>> examples,
    required Function(Map<String, String>) onTap,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.2),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const Text(
              'Coba navigasi:',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...examples.map((example) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ElevatedButton(
                    onPressed: () => onTap(example),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      minimumSize: const Size(double.infinity, 40),
                    ),
                    child: Text(example['label'] ?? example.values.join(' - ')),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String code) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(
            child: Text(
              code,
              style: TextStyle(
                fontFamily: 'monospace',
                color: Colors.blue.shade700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// User Detail Page
class UserDetailPage extends StatelessWidget {
  const UserDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = Get.parameters['id'] ?? 'Unknown';
    final userName = Get.arguments ?? 'Unknown User';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('User Profile'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 30),
              _buildInfoCard('User ID', userId, Icons.fingerprint),
              const SizedBox(height: 10),
              _buildInfoCard('Name', userName, Icons.badge),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Product Review Page
class ProductReviewPage extends StatelessWidget {
  const ProductReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final productId = Get.parameters['productId'] ?? 'Unknown';
    final reviewId = Get.parameters['reviewId'] ?? 'Unknown';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('Product Review'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.rate_review, size: 80, color: Colors.green),
              const SizedBox(height: 30),
              _buildInfoCard('Product ID', productId, Icons.shopping_bag),
              const SizedBox(height: 10),
              _buildInfoCard('Review ID', reviewId, Icons.comment),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.green),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Search Page
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final query = Get.parameters['query'] ?? '';
    final filter = Get.parameters['filter'] ?? 'all';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text('Search Results'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.search, size: 80, color: Colors.orange),
              const SizedBox(height: 30),
              _buildInfoCard('Search Query', query, Icons.text_fields),
              const SizedBox(height: 10),
              _buildInfoCard('Filter', filter, Icons.filter_list),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Query parameters diambil dari URL:\n/search?query=...&filter=...',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Blog Post Page
class BlogPostPage extends StatelessWidget {
  const BlogPostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final postId = Get.parameters['postId'] ?? 'Unknown';
    final sort = Get.parameters['sort'] ?? 'date';
    final order = Get.parameters['order'] ?? 'desc';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text('Blog Post'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.article, size: 80, color: Colors.purple),
              const SizedBox(height: 30),
              _buildInfoCard('Post ID', postId, Icons.numbers),
              const SizedBox(height: 10),
              _buildInfoCard('Sort By', sort, Icons.sort),
              const SizedBox(height: 10),
              _buildInfoCard('Order', order, Icons.swap_vert),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Mixed parameters:\nPath: /blog/:postId\nQuery: ?sort=...&order=...',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.purple),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
