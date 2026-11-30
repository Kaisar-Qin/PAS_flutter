import 'package:flutter_kaisar_17/Models/home_model.dart';
import 'package:get/get.dart';

class HomepageController extends GetxController{

  final saldo = 1000000.obs;

  RxList<MakananModel> listMakanan = [
    MakananModel(namaMakanan: "Nasi Goreng Spesial", hargaMakanan: 25000, gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpnhcPtut84-ETXVFCYi6b7Ok0jFZEt1FZGWkVXFayG5Sdr_u1075pT8E&s=10",deskripsiMakanan: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk."),
    MakananModel(namaMakanan: "Ayam Bakar Madu ", hargaMakanan: 30000, gambarMakanan: "https://buckets.sasa.co.id/v1/AUTH_Assets/Assets/p/website/medias/page_medias/Screen_Shot_2023-01-09_at_17_40_36_(1)_(1)_(1)_(1)_(1)_(1)_(1)_(1).png",deskripsiMakanan: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan."),
    MakananModel(namaMakanan: "Sate Ayam Madura", hargaMakanan: 28000, gambarMakanan: "https://upload.wikimedia.org/wikipedia/commons/f/f9/Sate_ayam_madura.jpg?utm_source=id.wikipedia.org&utm_campaign=index&utm_content=original",deskripsiMakanan: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental."),
    MakananModel(namaMakanan: "Mie Ayam Bakso", hargaMakanan: 20000, gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdGhtSWFpMzTddJ_UxSM2MA4ajSnM7xLV1v5r_2X-k7vwrihsjRRghk5U&s=10",deskripsiMakanan: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi."),
    MakananModel(namaMakanan: "Es Teh Manis Jumbo", hargaMakanan: 8000, gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTG8GafFs9HNMTJhghY8pMMJobLeI3-ssVFUNN9z3kUG2mrx0U8yZGpMbgy&s=10",deskripsiMakanan: "Minuman teh melati segar dengan gula asli dan es batu kristal.")
  ].obs;

   String get saldoText => "Saldo: ${formatRupiah(saldo.value)}";

  String formatRupiah(int nilai) {
    final angka = nilai.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => '.',
    );
    return "Rp $angka";
  }
}