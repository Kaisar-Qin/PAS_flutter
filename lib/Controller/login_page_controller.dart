
import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Models/login_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_kaisar_17/routes.dart';

class LoginController extends GetxController {
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();

  var isLoading = false.obs;
  var loginModel = Rxn<LoginModel>();

  Future<void> login() async {
    if (txtUsername.text.trim().isEmpty ||
        txtPassword.text.trim().isEmpty) {
      Get.snackbar("Error", "Username dan password harus terisi");
      return;
    }

    try {
      isLoading.value = true;

      final url = Uri.parse("https://mediadwi.com/api/latihan/login");

      final response = await http.post(
        url,
        body: {
          "username": txtUsername.text.trim(),
          "password": txtPassword.text.trim(),
        },
      );

      if (response.statusCode == 200) {
        loginModel.value = loginModelFromJson(response.body);

        if (loginModel.value?.status == true) {
          final prefs = await SharedPreferences.getInstance();

          await prefs.setString(
            "token",
            loginModel.value!.token,
          );

          print("TOKEN TERSIMPAN: ${prefs.getString("token")}");

          Get.snackbar(
            "Berhasil",
            loginModel.value!.message,
          );

          Get.offAllNamed(Routes.menu_drawer);
        } else {
          Get.snackbar(
            "Gagal",
            loginModel.value?.message ?? "Login gagal",
          );
        }
      } else {
        Get.snackbar("Gagal", "Periksa koneksi internet");
      }
    } catch (e) {
      Get.snackbar("Gagal", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    txtUsername.dispose();
    txtPassword.dispose();
    super.onClose();
  }
}
