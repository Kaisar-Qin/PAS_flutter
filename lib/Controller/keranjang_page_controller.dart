import 'package:flutter_kaisar_17/Models/home_model.dart';
import 'package:flutter_kaisar_17/Models/keranjang_model.dart';
import 'package:get/get.dart';

class KeranjangController extends GetxController {
  final listKeranjang = <KeranjangModel>[].obs;

  // Menambah pesanan. Jika menu sudah ada, jumlahnya saja yang ditambah
  void tambahPesanan(MakananModel makanan, int jumlah) {
    final index = listKeranjang.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );

    if (index >= 0) {
      listKeranjang[index].jumlah += jumlah;
      listKeranjang.refresh();
    } else {
      listKeranjang.add(KeranjangModel(makanan: makanan, jumlah: jumlah));
    }
  }

  void tambahJumlah(int index) {
    listKeranjang[index].jumlah++;
    listKeranjang.refresh();
  }

  void kurangJumlah(int index) {
    if (listKeranjang[index].jumlah > 1) {
      listKeranjang[index].jumlah--;
      listKeranjang.refresh();
    }
  }

  void hapusPesanan(int index) {
    listKeranjang.removeAt(index);
  }

  void kosongkanKeranjang() {
    listKeranjang.clear();
  }

  int get totalItem =>
      listKeranjang.fold(0, (total, item) => total + item.jumlah);

  int get subtotal =>
      listKeranjang.fold(0, (total, item) => total + item.totalHarga);

  // Diskon berdasarkan minimal pembelian
  int get persenDiskon {
    if (subtotal >= 250000) return 10;
    if (subtotal >= 200000) return 8;
    if (subtotal >= 100000) return 5;
    return 0;
  }

  // PPN dihitung dari total belanja
  int get ppn => subtotal * 5 ~/ 100;

  // Diskon dihitung dari total belanja
  int get diskon => subtotal * persenDiskon ~/ 100;

  int get totalBayar => subtotal + ppn - diskon;

  String formatRupiah(int nilai) {
    final angka = nilai.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => '.',
    );
    return "Rp $angka";
  }
}