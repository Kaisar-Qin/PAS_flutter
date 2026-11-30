import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Component/custom_makanan_card.dart';
import 'package:flutter_kaisar_17/Controller/home_page_controller.dart';
import 'package:flutter_kaisar_17/routes.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final homepageController = Get.put(HomepageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text(
          "List Makanan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF263238),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),

      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(16),
          scrollDirection: Axis.vertical,
          itemCount: homepageController.listMakanan.length,

          itemBuilder: (context, index) {
            final makanan = homepageController.listMakanan[index];

            return CustomMakananCard(
              nama: makanan.namaMakanan,
              harga: makanan.hargaMakanan.toString(),
              gambar: makanan.gambarMakanan,
              onTap: () {
                Get.toNamed(Routes.transaksi, arguments: makanan);
              },
            );
          },
        ),
      ),
    );
  }
}
