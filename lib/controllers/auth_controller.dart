import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  // TENTUKAN USERNAME DAN PASSWORD HARDCODE DI SINI
  final String hardcodeUsername = "cece"; // Ganti dengan username yang kamu mau
  final String hardcodePassword = "011";   // Ganti dengan 3 digit terakhir NIM kamu

  void login() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Kolom input tidak boleh kosong!", 
          backgroundColor: Colors.red.withOpacity(0.7), colorText: Colors.white);
      return;
    }

    // Validasi input mencocokkan dengan username dan password hardcode
    if (username == hardcodeUsername && password == hardcodePassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('username', username); // Menyimpan session login

      Get.offAllNamed('/main'); // Navigasi ke Halaman Utama/Home
    } else {
      // Menampilkan error jika username atau password tidak cocok
      Get.snackbar("Login Gagal", "Username atau Password salah!", 
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}