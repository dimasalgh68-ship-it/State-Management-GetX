import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';

class UniqueIdPage extends StatelessWidget {
  const UniqueIdPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('GetX Unique ID'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'GetBuilder dengan Unique ID',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              
              // GetBuilder dengan id 'joni'
              GetBuilder<CounterController>(
                id: 'joni',
                builder: (c) {
                  return Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        const Text('ID: joni', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('${c.count}', style: const TextStyle(fontSize: 40)),
                      ],
                    ),
                  );
                },
              ),

              // GetBuilder dengan id 'panjul'
              GetBuilder<CounterController>(
                id: 'panjul',
                builder: (c) {
                  return Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        const Text('ID: panjul', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('${c.count}', style: const TextStyle(fontSize: 40)),
                      ],
                    ),
                  );
                },
              ),

              // GetBuilder tanpa id (umum)
              GetBuilder<CounterController>(
                builder: (c) {
                  return Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        const Text('Tanpa ID (umum)', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('${c.count}', style: const TextStyle(fontSize: 40)),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // Tombol-tombol
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => Get.find<CounterController>().increment(),
                    child: const Text('Update Semua'),
                  ),
                  ElevatedButton(
                    onPressed: () => Get.find<CounterController>().incrementJoni(),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text('Update Joni'),
                  ),
                  ElevatedButton(
                    onPressed: () => Get.find<CounterController>().incrementPanjul(),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child: const Text('Update Panjul'),
                  ),
                  ElevatedButton(
                    onPressed: () => Get.find<CounterController>().incrementMultiple(),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                    child: const Text('Update Joni & Panjul'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
