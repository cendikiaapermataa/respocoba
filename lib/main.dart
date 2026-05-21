import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'bindings/auth_binding.dart';
import 'bindings/main_binding.dart';
import 'views/login_page.dart';
import 'views/main_page.dart';
import 'views/meal_detail_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('favorite_meals');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Responsi Mobile Makanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(
          0xFFFAFAFA,
        ), // Warna background abu sangat muda (minimalist)
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.pinkAccent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.pinkAccent),
        ),
      ),
      initialRoute: '/login',
      getPages: [
        GetPage(
          name: '/login',
          page: () => const LoginPage(),
          binding: AuthBinding(),
        ),
        GetPage(
          name: '/main',
          page: () => const MainPage(),
          binding: MainBinding(),
        ),
        GetPage(name: '/detail', page: () => const MealDetailPage()),
      ],
    );
  }
}
