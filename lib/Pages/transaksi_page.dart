import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Component/custom_button.dart';
import 'package:flutter_kaisar_17/Controller/transaksi_page_controller.dart';
import 'package:get/get.dart';

class TransaksiPage extends GetView<TransaksiPageController> {
  TransaksiPage({super.key});
  
  final transaksiPageController = Get.put(TransaksiPageController(Get.arguments));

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
                    onPressed: controller.kurangJumlah,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    controller.jumlahMakanan.value.toString(),
                    style: const TextStyle(fontSize: 18),
                  ),
                  IconButton(
                    onPressed: controller.tambahJumlah,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SizedBox(height: 24),
            CustomButton(
              text: "Bayar",
              icon: Icons.shopping_cart_outlined,
              onPressed: () {
                Get.defaultDialog(
                  title: "Rincian Pembayaran",
                  middleText:
                      "Subtotal: Rp ${controller.subtotal}\n"
                      "PPN (5%): Rp ${controller.ppn}\n"
                      "Total Bayar: Rp ${controller.totalbayar}",
                  textConfirm: "OK",
                  onConfirm: () => Get.back(),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
