import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/meal_controller.dart';

class MealDetailPage extends StatelessWidget {
  const MealDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mengambil argumen ID Makanan yang dikirim dari halaman sebelumnya
    final String idMeal = Get.arguments ?? '';
    final mealCtrl = Get.find<MealController>();

    // Memanggil API khusus detail makanan saat halaman dibuka
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mealCtrl.fetchMealDetail(idMeal);
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text(
          "Detail Resep Makanan",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.pinkAccent,
        elevation: 0,
        scrolledUnderElevation: 0, // Mencegah perubahan warna saat di-scroll
      ),
      body: Obx(() {
        if (mealCtrl.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.pinkAccent),
          );
        }

        var detail = mealCtrl.mealDetail.value;
        if (detail == null) {
          return const Center(child: Text("Gagal memuat data makanan."));
        }

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gambar Makanan
                    Hero(
                      tag: 'meal_image_${detail.idMeal}',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          detail.strMealThumb,
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Judul Makanan
                    Text(
                      detail.strMeal,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.black87,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Kategori & Area
                    Row(
                      children: [
                        _buildBadge(
                          Icons.category,
                          detail.strCategory ?? 'Food',
                        ),
                        const SizedBox(width: 12),
                        _buildBadge(
                          Icons.location_on,
                          detail.strArea ?? 'Unknown',
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Instruksi
                    const Text(
                      "Instructions",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      detail.strInstructions ?? 'Tidak ada instruksi tersedia.',
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),

            // Tombol Open Source (Area Bawah / Bottom Action)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade100.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final sourceUrl = detail.strSource;
                      if (sourceUrl != null && sourceUrl.isNotEmpty) {
                        final Uri url = Uri.parse(sourceUrl);
                        if (!await launchUrl(url)) {
                          Get.snackbar(
                            "Error",
                            "Gagal membuka link",
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white,
                          );
                        }
                      } else {
                        Get.snackbar(
                          "Info",
                          "Link resep tidak tersedia",
                          backgroundColor: Colors.orange,
                          colorText: Colors.white,
                        );
                      }
                    },
                    icon: const Icon(Icons.language),
                    label: const Text("Open Source Website"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.pink.shade50, // Latar tombol soft pink
                      foregroundColor:
                          Colors.pinkAccent, // Teks dan icon pink accent
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  // Widget bantuan untuk membuat badge Kategori & Area biar rapi
  Widget _buildBadge(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.pinkAccent),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
