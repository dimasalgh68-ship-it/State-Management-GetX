import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackbarDialogPage extends StatelessWidget {
  const SnackbarDialogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SnackBar, Dialog & BottomSheet'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // SnackBar Section
            _buildSectionTitle('📢 GetX SnackBar'),
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: _showSimpleSnackbar,
              icon: const Icon(Icons.info),
              label: const Text('Simple SnackBar'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showCustomSnackbar,
              icon: const Icon(Icons.star),
              label: const Text('Custom SnackBar'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showSnackbarWithAction,
              icon: const Icon(Icons.touch_app),
              label: const Text('SnackBar with Action'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showFloatingSnackbar,
              icon: const Icon(Icons.cloud),
              label: const Text('Floating SnackBar'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan),
            ),
            
            const SizedBox(height: 30),
            
            // Dialog Section
            _buildSectionTitle('💬 GetX Dialog'),
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: _showSimpleDialog,
              icon: const Icon(Icons.chat_bubble),
              label: const Text('Simple Dialog'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showConfirmDialog,
              icon: const Icon(Icons.help),
              label: const Text('Confirm Dialog'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showCustomDialog,
              icon: const Icon(Icons.dashboard_customize),
              label: const Text('Custom Dialog'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showInputDialog,
              icon: const Icon(Icons.edit),
              label: const Text('Input Dialog'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
            ),
            
            const SizedBox(height: 30),
            
            // BottomSheet Section
            _buildSectionTitle('📋 GetX BottomSheet'),
            const SizedBox(height: 10),
            
            ElevatedButton.icon(
              onPressed: _showSimpleBottomSheet,
              icon: const Icon(Icons.arrow_upward),
              label: const Text('Simple BottomSheet'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showCustomBottomSheet,
              icon: const Icon(Icons.layers),
              label: const Text('Custom BottomSheet'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton.icon(
              onPressed: _showMenuBottomSheet,
              icon: const Icon(Icons.menu),
              label: const Text('Menu BottomSheet'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
            ),
            
            const SizedBox(height: 30),
            
            // Info Card
            _buildInfoCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '💡 Keuntungan GetX:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 8),
          Text('✅ Tidak perlu BuildContext'),
          Text('✅ Mudah dikustomisasi'),
          Text('✅ Animasi smooth'),
          Text('✅ Auto dismiss'),
          Text('✅ Bisa dipanggil dari mana saja'),
        ],
      ),
    );
  }

  // ========== SNACKBAR METHODS ==========
  
  void _showSimpleSnackbar() {
    Get.snackbar(
      'Simple SnackBar',
      'Ini adalah snackbar sederhana dari GetX',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _showCustomSnackbar() {
    Get.snackbar(
      'Custom SnackBar',
      'SnackBar dengan custom style dan icon',
      icon: const Icon(Icons.star, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.purple,
      colorText: Colors.white,
      borderRadius: 20,
      margin: const EdgeInsets.all(15),
      duration: const Duration(seconds: 3),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }

  void _showSnackbarWithAction() {
    Get.snackbar(
      'Action SnackBar',
      'Klik tombol untuk melakukan aksi',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange,
      colorText: Colors.white,
      mainButton: TextButton(
        onPressed: () {
          Get.back(); // Close snackbar
          Get.snackbar(
            'Success',
            'Aksi berhasil dijalankan!',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
          );
        },
        child: const Text(
          'UNDO',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void _showFloatingSnackbar() {
    Get.snackbar(
      'Floating SnackBar',
      'SnackBar mengambang dengan shadow',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.cyan,
      colorText: Colors.white,
      borderRadius: 30,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      boxShadows: [
        BoxShadow(
          color: Colors.cyan.withValues(alpha: 0.5),
          spreadRadius: 2,
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
      icon: const Icon(Icons.cloud_done, color: Colors.white, size: 30),
      shouldIconPulse: true,
      barBlur: 20,
    );
  }

  // ========== DIALOG METHODS ==========
  
  void _showSimpleDialog() {
    Get.defaultDialog(
      title: 'Simple Dialog',
      middleText: 'Ini adalah dialog sederhana dari GetX',
      textConfirm: 'OK',
      confirmTextColor: Colors.white,
      onConfirm: () => Get.back(),
    );
  }

  void _showConfirmDialog() {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Apakah Anda yakin ingin menghapus item ini?',
      textCancel: 'Batal',
      textConfirm: 'Hapus',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      cancelTextColor: Colors.black,
      onConfirm: () {
        Get.back();
        Get.snackbar(
          'Deleted',
          'Item berhasil dihapus',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      onCancel: () {
        Get.snackbar(
          'Cancelled',
          'Aksi dibatalkan',
          backgroundColor: Colors.grey,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }

  void _showCustomDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purple.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.celebration,
                size: 60,
                color: Colors.white,
              ),
              const SizedBox(height: 15),
              const Text(
                'Custom Dialog',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Dialog dengan custom design dan gradient background',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  child: Text('Tutup'),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  void _showInputDialog() {
    final TextEditingController nameController = TextEditingController();
    
    Get.defaultDialog(
      title: 'Input Dialog',
      content: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Nama',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Masukkan nama Anda',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
      textCancel: 'Batal',
      textConfirm: 'Simpan',
      confirmTextColor: Colors.white,
      onConfirm: () {
        if (nameController.text.isNotEmpty) {
          Get.back();
          Get.snackbar(
            'Success',
            'Halo, ${nameController.text}!',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        } else {
          Get.snackbar(
            'Error',
            'Nama tidak boleh kosong',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
          );
        }
      },
    );
  }

  // ========== BOTTOMSHEET METHODS ==========
  
  void _showSimpleBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Simple BottomSheet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ini adalah bottom sheet sederhana dari GetX',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Tutup'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomBottomSheet() {
    Get.bottomSheet(
      Container(
        height: 300,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade400, Colors.pink.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            const Icon(
              Icons.favorite,
              size: 60,
              color: Colors.white,
            ),
            const SizedBox(height: 15),
            const Text(
              'Custom BottomSheet',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                'BottomSheet dengan gradient dan custom design',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.pink,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'Tutup',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
      isDismissible: true,
      enableDrag: true,
    );
  }

  void _showMenuBottomSheet() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pilih Aksi',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.share, color: Colors.blue),
              title: const Text('Share'),
              onTap: () {
                Get.back();
                Get.snackbar('Share', 'Item dibagikan',
                    backgroundColor: Colors.blue, colorText: Colors.white);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.orange),
              title: const Text('Edit'),
              onTap: () {
                Get.back();
                Get.snackbar('Edit', 'Mode edit diaktifkan',
                    backgroundColor: Colors.orange, colorText: Colors.white);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete'),
              onTap: () {
                Get.back();
                Get.snackbar('Delete', 'Item dihapus',
                    backgroundColor: Colors.red, colorText: Colors.white);
              },
            ),
            ListTile(
              leading: const Icon(Icons.cancel, color: Colors.grey),
              title: const Text('Cancel'),
              onTap: () => Get.back(),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
