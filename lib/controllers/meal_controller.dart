import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class MealController extends GetxController {
  var selectedCategory = 'Beef'.obs; // Kategori makanan default awal [cite: 40]
  var mealsList = <Meal>[].obs;
  var isLoading = false.obs;
  var mealDetail = Rxn<Meal>();

  // Cache untuk menampung data nama Negara asal (strArea) makanan
  var areaDetailsCache = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMealsByCategory(selectedCategory.value);
  }

  // Ambil data makanan sesuai filter kategori [cite: 40, 54]
  void fetchMealsByCategory(String category) async {
    selectedCategory.value = category;
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/filter.php?c=$category',
        ),
      );
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['meals'] != null) {
          var list = (data['meals'] as List)
              .map((m) => Meal.fromJson(m))
              .toList();
          mealsList.value = list;

          // Lakukan background fetch detail untuk mendapatkan data nama Negara asal (strArea)
          for (var item in list) {
            fetchAreaInfo(item.idMeal);
          }
        } else {
          mealsList.clear();
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Gagal memuat data makanan dari API");
    } finally {
      isLoading.value = false;
    }
  }

  void fetchAreaInfo(String idMeal) async {
    if (areaDetailsCache.containsKey(idMeal)) return;
    try {
      final response = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$idMeal',
        ),
      );
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['meals'] != null) {
          String area = data['meals'][0]['strArea'] ?? 'Unknown';
          areaDetailsCache[idMeal] = area;
        }
      }
    } catch (_) {}
  }

  // Ambil detail makanan lengkap berdasarkan id
  Future<void> fetchMealDetail(String idMeal) async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$idMeal',
        ),
      );
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['meals'] != null && (data['meals'] as List).isNotEmpty) {
          mealDetail.value = Meal.fromJson(data['meals'][0]);
          // Cache area info for this meal
          final area = mealDetail.value?.strArea;
          if (area != null) areaDetailsCache[idMeal] = area;
          return;
        }
      }
      mealDetail.value = null;
    } catch (e) {
      mealDetail.value = null;
      Get.snackbar("Error", "Gagal memuat detail makanan");
    } finally {
      isLoading.value = false;
    }
  }
}
