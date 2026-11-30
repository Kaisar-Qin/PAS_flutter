import 'package:flutter/material.dart';
import 'package:flutter_kaisar_17/Component/custom_team_card.dart';
import 'package:flutter_kaisar_17/Controller/feats_page_controller.dart';
import 'package:get/get.dart';

class FeatsPage extends StatelessWidget {
  FeatsPage({super.key});

  final featsPageController = Get.put(FeatsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF0),

      appBar: AppBar(
        title: const Text(
          "Teams",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF263238),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Container(
        margin: const EdgeInsets.all(10),
        child: Obx(
          () => featsPageController.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(6),
                  scrollDirection: Axis.vertical,
                  itemCount:
                      featsPageController.listModel.value?.teams.length ?? 0,

                  itemBuilder: (context, index) {
                    final teams =
                        featsPageController.listModel.value?.teams[index];

                    return CustomTeamCard(
                      nama: teams?.strTeam ?? "-",
                      stadion: teams?.strStadium ?? "-",
                      gambar: teams?.strBadge ?? "",
                    );
                  },
                ),
        ),
      ),
    );
  }
}
