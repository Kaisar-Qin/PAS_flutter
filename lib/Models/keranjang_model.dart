import 'package:flutter_kaisar_17/Models/home_model.dart';

class KeranjangModel {
  final MakananModel makanan;
  int jumlah;

  KeranjangModel({required this.makanan, required this.jumlah});

  int get totalHarga => makanan.hargaMakanan * jumlah;
}