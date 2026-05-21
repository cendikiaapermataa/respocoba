import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_controller.dart';

class FavoritePage extends GetView<FavoriteController> {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites 💖")),
      body: Obx(() {
        if (controller.favoriteMealsList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 64,
                  color: Colors.pink.shade100,
                ),
                const SizedBox(height: 16),
                Text(
                  "Belum ada favorit nih!",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.favoriteMealsList.length,
          itemBuilder: (context, index) {
            var meal = controller.favoriteMealsList[index];
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.pink.shade50, width: 1),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(8),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    meal.strMealThumb,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  meal.strMeal,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  meal.strArea ?? 'Food',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.heart_broken, color: Colors.redAccent),
                  // Panggil fungsi removeFromFavorite agar snackbar notifikasi jalan
                  onPressed: () =>
                      controller.removeFromFavorite(meal.idMeal, meal.strMeal),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
