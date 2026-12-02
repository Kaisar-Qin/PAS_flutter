import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Component/custom_button.dart';
import 'package:flutter_kaisar_17/Controller/keranjang_page_controller.dart';
import 'package:get/get.dart';

class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final controller = Get.put(KeranjangController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Keranjang"),
        backgroundColor: const Color(0xFF263238),
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (controller.listKeranjang.isEmpty) {
          return const Center(child: Text("Keranjang masih kosong"));
        }

        return Column(
          children: [
            // Daftar pesanan
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.listKeranjang.length,
                itemBuilder: (context, index) {
                  final item = controller.listKeranjang[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.makanan.namaMakanan,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${controller.formatRupiah(item.makanan.hargaMakanan)} x ${item.jumlah} = ${controller.formatRupiah(item.totalHarga)}",
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () => controller.kurangJumlah(index),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                              Text("${item.jumlah}"),
                              IconButton(
                                onPressed: () => controller.tambahJumlah(index),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () => controller.hapusPesanan(index),
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Rincian dan tombol bayar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    barisRincian(
                      "Total",
                      controller.formatRupiah(controller.subtotal),
                    ),
                    barisRincian(
                      "PPN (5%)",
                      "+ ${controller.formatRupiah(controller.ppn)}",
                    ),
                    barisRincian(
                      "Diskon (${controller.persenDiskon}%)",
                      "- ${controller.formatRupiah(controller.diskon)}",
                    ),
                    const Divider(),
                    barisRincian(
                      "Total Bayar",
                      controller.formatRupiah(controller.totalBayar),
                    ),
                    const SizedBox(height: 12),
                    CustomButton(
                      text: "Bayar",
                      icon: Icons.payments_outlined,
                      centerText: true,
                      onPressed: tampilkanPembayaran,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget barisRincian(String judul, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(judul), Text(nilai)],
      ),
    );
  }

  void tampilkanPembayaran() {
    Get.defaultDialog(
      title: "Konfirmasi Pembayaran",
      middleText:
          "Total: ${controller.formatRupiah(controller.subtotal)}\n"
          "PPN (5%): + ${controller.formatRupiah(controller.ppn)}\n"
          "Diskon (${controller.persenDiskon}%): - ${controller.formatRupiah(controller.diskon)}\n"
          "Total Bayar: ${controller.formatRupiah(controller.totalBayar)}",
      textCancel: "Batal",
      textConfirm: "Bayar",
      onConfirm: () {
        Get.back();
        controller.kosongkanKeranjang();
      },
    );
  }
}