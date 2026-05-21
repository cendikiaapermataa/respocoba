import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationService extends GetxService {
  // Fungsi untuk inisialisasi service saat aplikasi pertama kali berjalan
  Future<NotificationService> init() async {
    // Di sini kamu bisa menambahkan setup seperti AwesomeNotifications atau Firebase
    debugPrint("Notification Service Berhasil Diinisialisasi");
    return this;
  }

  // Fungsi bawaan untuk menampilkan pesan/notifikasi sederhana dalam aplikasi
  void showNotification({required String title, required String message}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.blue.withOpacity(0.8),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }
}