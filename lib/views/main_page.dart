import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/main_controller.dart';
import '../controllers/meal_controller.dart';
import '../controllers/favorite_controller.dart';
import 'favorite_page.dart';

class MainPage extends GetView<MainController> {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [const MealListPage(), const FavoritePage()];

    return Obx(
      () => Scaffold(
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeIndex,
          selectedItemColor: Colors.pinkAccent,
          unselectedItemColor: Colors.grey.shade400,
          backgroundColor: Colors.white,
          elevation: 10,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.restaurant),
              label: 'Menu',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
          ],
        ),
      ),
    );
  }
}

class MealListPage extends StatelessWidget {
  const MealListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mainCtrl = Get.find<MainController>();
    final mealCtrl = Get.find<MealController>();
    final favCtrl = Get.find<FavoriteController>();
    final List<String> categories = ['Beef', 'Chicken', 'Pork'];

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            "Hi, ${mainCtrl.username.value}! 👋",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              // --- TAMPILKAN POP-UP KONFIRMASI LOGOUT ---
              Get.defaultDialog(
                title: "Konfirmasi",
                titleStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                  fontSize: 20,
                ),
                middleText: "Apakah Anda yakin ingin logout?",
                middleTextStyle: const TextStyle(color: Colors.black87),
                radius: 16, // Ujung pop-up membulat
                textCancel: "Batal",
                cancelTextColor: Colors.pinkAccent,
                textConfirm: "Logout",
                confirmTextColor: Colors.white,
                buttonColor: Colors.pinkAccent,
                onConfirm: () {
                  Get.back(); // Tutup pop-up dulu
                  mainCtrl.logout(); // Baru jalankan fungsi logout
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Text(
              "What would you like\nto eat today?",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
                height: 1.2,
              ),
            ),
          ),

          // Chips Filter Pink
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                String cat = categories[index];
                return Obx(() {
                  bool isSelected = mealCtrl.selectedCategory.value == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: ChoiceChip(
                      label: Text(
                        cat,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.pinkAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: Colors.pinkAccent,
                      backgroundColor: Colors.pink.shade50,
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onSelected: (_) => mealCtrl.fetchMealsByCategory(cat),
                    ),
                  );
                });
              },
            ),
          ),
          const SizedBox(height: 16),

          // List Makanan
          Expanded(
            child: Obx(() {
              if (mealCtrl.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.pinkAccent),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: mealCtrl.mealsList.length,
                itemBuilder: (context, index) {
                  var meal = mealCtrl.mealsList[index];
                  String country =
                      mealCtrl.areaDetailsCache[meal.idMeal] ?? 'Loading...';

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
                        country,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                      trailing: Obx(() {
                        bool isFav = favCtrl.isFavorite(meal.idMeal);
                        return IconButton(
                          icon: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav
                                ? Colors.pinkAccent
                                : Colors.grey.shade400,
                            size: 28,
                          ),
                          onPressed: () =>
                              favCtrl.toggleFavorite(meal, country),
                        );
                      }),
                      onTap: () =>
                          Get.toNamed('/detail', arguments: meal.idMeal),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
