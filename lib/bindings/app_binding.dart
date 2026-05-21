import 'package:get/get.dart';
import '../services/notification_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Get.put dengan permanent: true agar service tidak hancur saat pindah halaman
    Get.put<NotificationService>(NotificationService(), permanent: true);
  }
}