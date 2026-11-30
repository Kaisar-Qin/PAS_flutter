import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Component/custom_button.dart';
import 'package:flutter_kaisar_17/Controller/transaksi_page_controller.dart';
import 'package:get/get.dart';

class TransaksiPage extends GetView<TransaksiPageController> {
  TransaksiPage({super.key});
  final controller = Get.put(TransaksiPageController(Get.arguments));

  @override
  Widget build(BuildContext context) {
    final produk = controller.makanan;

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

            const Text(
              "Rincian Pembayaran",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Obx(
              () => Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Subtotal"),
                      Text("Rp ${controller.subtotal}"),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("PPN (5%)"),
                      Text("Rp ${controller.ppn}"),
                    ],
                  ),

                  const Divider(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Bayar",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Rp ${controller.totalbayar}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tombol Bayar berada di dalam halaman scroll
            CustomButton(
              text: "Bayar",
              icon: Icons.shopping_cart_outlined,
              onPressed: () {
                Get.snackbar(
                  "Transaksi",
                  "Total pembayaran: Rp ${controller.totalbayar}",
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
