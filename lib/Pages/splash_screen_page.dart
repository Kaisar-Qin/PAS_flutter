
import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Controller/splash_screen_page_controller.dart';
import 'package:get/get.dart';

class SplashScreenPage extends StatelessWidget {
  SplashScreenPage({super.key});

  final splashScreenController = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
   return Scaffold(
  backgroundColor: Colors.blue,
  body: const Center(
    child: CircularProgressIndicator(
      color: Colors.white,
    ),
  ),
);
}
}