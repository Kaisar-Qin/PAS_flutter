
import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Menu/feats_page.dart';
import 'package:flutter_kaisar_17/Menu/home_page.dart';
import 'package:flutter_kaisar_17/Menu/profile_page.dart';
import 'package:flutter_kaisar_17/routes.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MenuDrawerController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void changePage(int index) {
    selectedIndex.value = index;
  }

  List<Widget> listPages = [
    Homepage(),
    FeatsPage(),
    Profilepage()
  ];

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("token");

    print("TOKEN SETELAH LOGOUT: ${prefs.getString("token")}");

    Get.snackbar(
      "Berhasil",
      "Kamu berhasil logout",
    );

    Get.offAllNamed(Routes.login);
  }
}
