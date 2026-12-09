import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Controller/keranjang_page_controller.dart';
import 'package:flutter_kaisar_17/Controller/menu_drawer_controller.dart';
import 'package:flutter_kaisar_17/Pages/keranjang_page.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_kaisar_17/routes.dart';

class MenuDrawerPage extends StatelessWidget {
  MenuDrawerPage({super.key});

  final menuDrawerController = Get.put(MenuDrawerController());
  final keranjangController = Get.put(KeranjangController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: menuDrawerController.selectedIndex.value,
          children: menuDrawerController.listPages,
        ),
        // Profile (index 2) memakai AppBar miliknya sendiri
        appBar: menuDrawerController.selectedIndex.value == 2
            ? null
            : AppBar(
                title: Text(
                  [
                    "List Makanan",
                    "Feat",
                    "Profile",
                  ][menuDrawerController.selectedIndex.value],
                ),
                backgroundColor: const Color(0xFF263238),
                foregroundColor: Colors.white,
                actions: [
                  // Tombol keranjang hanya muncul di Home
                  if (menuDrawerController.selectedIndex.value == 0)
                    Obx(
                      () => IconButton(
                        onPressed: () {
                          Get.to(() => KeranjangPage());
                        },
                        icon: Badge(
                          isLabelVisible: keranjangController.totalItem > 0,
                          label: Text("${keranjangController.totalItem}"),
                          child: const Icon(Icons.shopping_cart_outlined),
                        ),
                      ),
                    ),
                ],
              ),
        drawer: Drawer(
          child: ListView(
            children: [
              ListTile(
                leading: Icon(Icons.home_outlined),
                title: Text("Home"),
                onTap: () {
                  menuDrawerController.changePage(0);
                  Get.back();
                },
              ),
              ListTile(
                leading: Icon(Icons.sports_soccer),
                title: Text("Feat"),
                onTap: () {
                  menuDrawerController.changePage(1);
                  Get.back();
                },
              ),
              ListTile(
                leading: Icon(Icons.person_2_outlined),
                title: Text("Profile"),
                onTap: () {
                  menuDrawerController.changePage(2);
                  Get.back();
                },
              ),
              ListTile(
                    leading: const Icon(Icons.logout),
                title: const Text("Logout"),
                onTap: () {
                  menuDrawerController.logout();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
