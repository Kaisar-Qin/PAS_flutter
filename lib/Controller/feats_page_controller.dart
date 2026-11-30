import 'package:flutter_kaisar_17/Models/team_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class FeatsController extends GetxController {
  var isLoading = false.obs;
  var listModel = Rxn<PremierLeagueModel>();

  @override
  void onInit() {
    super.onInit();
    fetchSport();
  }

  Future<void> fetchSport() async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        listModel.value =
            premierLeagueModelFromJson(response.body);

        final teams = listModel.value?.teams;

        if (teams != null && teams.isNotEmpty) {
          Get.snackbar(
            "Berhasil",
            "${teams.length} data ditemukan",
          );
        } else {
          Get.snackbar(
            "Gagal",
            "Data tidak ditemukan",
          );
        }
      } else {
        Get.snackbar(
          "Gagal",
          "Status: ${response.statusCode}",
        );
      }
    } catch (e) {
      Get.snackbar("Gagal", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
