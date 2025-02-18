// team_data.dart
// Team Data Model: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import '/Services/team_services.dart';

/// ---------------------------------------------------------------------------------------------
// ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE MODEL CLASS TO REPRESENT SUPABASE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class TeamData {
  final int? id;
  final DateTime? createdAt;
  final String name;
  final String location;
  final String? logo; // If you want to store a URL or base64 string for the logo
  final String? year; // Example: 2023, 2024, etc.

  TeamData({
    this.id,
    this.createdAt,
    required this.name,
    required this.location,
    this.logo,
    this.year,
  });

  // 2.1 CREATE A DATA INSTANCE FROM A JSON MAP
  factory TeamData.fromJson(Map<String, dynamic> json) {
    return TeamData(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      location: json['location'] as String,
      logo: json['logo'] as String?,
      year: json['year'] as String?,
    );
  }

  // 2.2 CONVERTS A DATA INSTANCE INTO A JSON MAP
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'logo': logo,
      'year': year,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. CREATE CLASS FOR LOGIC OF UI =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class MyTeamViewModel {
  final TeamDataService _teamDataService = TeamDataService();

  Future<TeamData> createTeam({
    required String name,
    required String location,
    String? logo,
    String? year,
  }) async {
    final teamData = TeamData(
      name: name,
      location: location,
      logo: logo,
      year: year,
    );
    return await _teamDataService.createTeam(teamData);
  }

  Future<List<TeamData>> getTeams() async {
    return await _teamDataService.getTeamData();
  }

  Future<TeamData> updateTeam(TeamData updatedTeam) async {
    return await _teamDataService.updateTeam(updatedTeam);
  }

  Future<void> deleteTeam(int id) async {
    await _teamDataService.deleteTeam(id);
  }
}
/// ---------------------------------------------------------------------------------------------
// ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Data Model: END
