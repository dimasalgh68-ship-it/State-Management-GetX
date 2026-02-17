import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/workers_controller.dart';

class WorkersPage extends StatelessWidget {
  const WorkersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WorkersController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('GetX Workers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.reset,
            tooltip: 'Reset All',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '4 Jenis Workers:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    _buildWorkerInfo('ever()', 'Setiap perubahan', Colors.blue),
                    _buildWorkerInfo('once()', 'Hanya sekali', Colors.green),
                    _buildWorkerInfo('debounce()', 'Setelah delay', Colors.orange),
                    _buildWorkerInfo('interval()', 'Dengan interval', Colors.purple),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 1. ever() - Count
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('ever()', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text('Dipanggil setiap kali count berubah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Obx(() => Text(
                          '${controller.count}',
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                        )),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: controller.decrement,
                          icon: const Icon(Icons.remove),
                          label: const Text('Kurang'),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: controller.increment,
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Coba tambah sampai 10!',
                      style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),

            // 2. once() - Name
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('once()', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text('Hanya dipanggil sekali'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      decoration: const InputDecoration(
                        labelText: 'Masukkan Nama',
                        border: OutlineInputBorder(),
                        hintText: 'Ketik nama Anda...',
                      ),
                      onChanged: controller.updateName,
                    ),
                    const SizedBox(height: 10),
                    Obx(() => Text(
                          controller.name.value.isEmpty
                              ? 'Belum ada nama'
                              : 'Nama: ${controller.name.value}',
                          style: const TextStyle(fontSize: 16),
                        )),
                    const SizedBox(height: 5),
                    const Text(
                      'Snackbar hanya muncul sekali saat pertama diisi',
                      style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),

            // 3. debounce() - Search
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('debounce()', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text('Delay 800ms setelah berhenti mengetik'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      decoration: const InputDecoration(
                        labelText: 'Search',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Ketik untuk search...',
                      ),
                      onChanged: controller.updateSearch,
                    ),
                    const SizedBox(height: 10),
                    Obx(() => Text(
                          controller.searchQuery.value.isEmpty
                              ? 'Belum ada query'
                              : 'Query: ${controller.searchQuery.value}',
                          style: const TextStyle(fontSize: 16),
                        )),
                    const SizedBox(height: 5),
                    const Text(
                      'Cocok untuk API calls, auto-complete',
                      style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),

            // 4. interval() - Loading
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('interval()', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text('Dipanggil dengan interval 1 detik'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Obx(() => SwitchListTile(
                          title: const Text('Loading Status'),
                          subtitle: Text(
                            controller.isLoading.value ? 'Loading...' : 'Idle',
                          ),
                          value: controller.isLoading.value,
                          onChanged: (value) => controller.toggleLoading(),
                        )),
                    const SizedBox(height: 5),
                    const Text(
                      'Cocok untuk auto-save, periodic checks',
                      style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Console Info
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Cek console untuk melihat log workers',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkerInfo(String name, String desc, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text('$name - $desc', style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
