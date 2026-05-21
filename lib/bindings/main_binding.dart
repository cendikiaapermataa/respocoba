import 'package:get/get.dart';
import '../controllers/main_controller.dart';
import '../controllers/meal_controller.dart';
import '../controllers/favorite_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController());
    Get.lazyPut(() => MealController());
    Get.lazyPut(() => FavoriteController());
  }
}