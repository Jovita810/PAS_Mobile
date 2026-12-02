import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:jovita_pas_mobile/models/team_model.dart';

class TeamController extends GetxController {
  var listTeam = <TeamModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }


  Future<void> loadData() async {
    isLoading.value = true;
    try {
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        //listTeam.value = teamListFromJson(response.body);
        final hasil = premierLeagueModelFromJson(response.body);
        listTeam.value = hasil.teams;
      } else {
        print("Gagal mengambil data: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
