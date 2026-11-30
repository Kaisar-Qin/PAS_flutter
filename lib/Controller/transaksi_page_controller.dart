
import 'package:flutter_kaisar_17/Models/home_model.dart';
import 'package:get/get.dart';

class TransaksiPageController extends GetxController {
  final MakananModel makanan;

  TransaksiPageController(this.makanan);

  var jumlahMakanan = 1.obs;

  int get subtotal => makanan.hargaMakanan * jumlahMakanan.value;

  int get ppn => subtotal * 5 ~/ 100;

  int get totalbayar => subtotal + ppn;

  void tambahJumlah() {
    jumlahMakanan.value++;
  }

  void kurangJumlah() {
    if (jumlahMakanan.value > 1) {
      jumlahMakanan.value--;
    }
  }
}
