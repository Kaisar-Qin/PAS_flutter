
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_kaisar_17/routes.dart';

class SplashScreenController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    checkLogin();
  }

  Future<void> checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    print("TOKEN TERBACA: $token");

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.menu_drawer);
    } else {
      Get.offAllNamed(Routes.login);
    }
  }
}
