import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/meal.dart';

class FavoriteController extends GetxController {
  var favoriteMealsList = <Meal>[].obs;
  final Box _box = Hive.box('favorite_meals');

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    favoriteMealsList.clear();
    for (var key in _box.keys) {
      var item = _box.get(key);
      if (item != null) {
        favoriteMealsList.add(
          Meal(
            idMeal: item['idMeal'] ?? '',
            strMeal: item['strMeal'] ?? '',
            strMealThumb: item['strMealThumb'] ?? '',
            strArea: item['strArea'] ?? '',
            strCategory: item['strCategory'] ?? '',
          ),
        );
      }
    }
  }

  // Obx akan otomatis bereaksi jika kita cek menggunakan method .any() pada list yang .obs
  bool isFavorite(String idMeal) {
    return favoriteMealsList.any((meal) => meal.idMeal == idMeal);
  }

  void toggleFavorite(Meal meal, String area) {
    if (_box.containsKey(meal.idMeal)) {
      _box.delete(meal.idMeal);
      Get.snackbar(
        "Dihapus",
        "${meal.strMeal} dihapus dari favorit",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.white,
        colorText: Colors.pinkAccent,
        icon: const Icon(Icons.delete_outline, color: Colors.pinkAccent),
      );
    } else {
      _box.put(meal.idMeal, {
        'idMeal': meal.idMeal,
        'strMeal': meal.strMeal,
        'strMealThumb': meal.strMealThumb,
        'strArea': area,
        'strCategory': meal.strCategory ?? '',
      });
      Get.snackbar(
        "Berhasil",
        "${meal.strMeal} ditambahkan ke favorit! 💖",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.pink.shade50,
        colorText: Colors.pink.shade900,
        icon: Icon(Icons.favorite, color: Colors.pink.shade400),
      );
    }
    loadFavorites(); // Memicu UI untuk update warna love langsung
  }

  void removeFromFavorite(String idMeal, String mealName) {
    _box.delete(idMeal);
    loadFavorites();
    Get.snackbar(
      "Dihapus",
      "$mealName dihapus dari favorit",
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.white,
      colorText: Colors.pinkAccent,
      icon: const Icon(Icons.delete_outline, color: Colors.pinkAccent),
    );
  }
}
