import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Component/custom_button.dart';
import 'package:flutter_kaisar_17/Controller/keranjang_page_controller.dart';
import 'package:flutter_kaisar_17/Controller/transaksi_page_controller.dart';
import 'package:get/get.dart';

class TransaksiPage extends GetView<TransaksiPageController> {
  TransaksiPage({super.key});
  final transaksiPageController = Get.put(TransaksiPageController(Get.arguments));
  final keranjangController = Get.put(KeranjangController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    final produk = transaksiPageController.makanan;

    return Scaffold(
      appBar: AppBar(title: Text(produk.namaMakanan)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                produk.gambarMakanan,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.fastfood, size: 100);
                },
              ),
            ),

            const SizedBox(height: 20),

            Text(
              produk.namaMakanan,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            Text(
              "Rp ${produk.hargaMakanan}",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 16),

            Text(produk.deskripsiMakanan),

            const SizedBox(height: 24),

            const Text(
              "Jumlah Makanan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Obx(
              () => Row(
                children: [
                  IconButton(
                    onPressed: transaksiPageController.kurangJumlah,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    transaksiPageController.jumlahMakanan.value.toString(),
                    style: const TextStyle(fontSize: 18),
                  ),
                  IconButton(
                    onPressed: transaksiPageController.tambahJumlah,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            CustomButton(
              text: "Pesan",
              icon: Icons.add_shopping_cart,
              onPressed: () {
                keranjangController.tambahPesanan(
                  produk,
                  transaksiPageController.jumlahMakanan.value,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${produk.namaMakanan} masuk keranjang"),
                    duration: const Duration(seconds: 2),
                  ),
                );

                Get.back();
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}