import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jovita_pas_mobile/controller/team_controller.dart';

class FeatPage extends StatelessWidget {
  final controller = Get.put(TeamController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          padding: EdgeInsets.all(10),
          itemCount: controller.listTeam.length,
          itemBuilder: (context, index) {
            final team = controller.listTeam[index];
            return Card(
              margin: EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Row(
                  children: [
                    Image.network(
                      team.strBadge,
                      height: 100,
                      width: 120,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            team.strTeam,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            team.strStadium,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12.6),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
