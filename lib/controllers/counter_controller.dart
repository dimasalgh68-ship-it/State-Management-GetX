import 'package:get/get.dart';

class CounterController extends GetxController {
  // Simple state (non-reactive)
  int count = 0;

  void increment() {
    count++;
    update(); // Update semua GetBuilder
  }

  void incrementJoni() {
    count++;
    update(['joni']); // Update hanya GetBuilder dengan id 'joni'
  }

  void incrementPanjul() {
    count++;
    update(['panjul']); // Update hanya GetBuilder dengan id 'panjul'
  }

  void incrementMultiple() {
    count++;
    update(['joni', 'panjul']); // Update GetBuilder dengan id 'joni' dan 'panjul'
  }
}
