// Team Data Model: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import '/services/team_services.dart';
/// ---------------------------------------------------------------------------------------------
// ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE MODEL CLASS TO REPRESENT SUPABASE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class TeamData {
  final int? id;
  final DateTime? createdAt;
  final String teamName;
  final String teamLocation;

  TeamData({
    this.id,
    this.createdAt,
    required this.teamName,
    required this.teamLocation,
  });

// 2.1 CREATE A DATA INSTANCE FROM A JSON MAP
  /// Creates a [TeamData] instance from a JSON map.
  factory TeamData.fromJson(Map<String, dynamic> json) {
    return TeamData(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      teamName: json['team_name'] as String,
      teamLocation: json['team_location'] as String,
    );
  }

// 2.2 CONVERTS A DATA INSTANCE INTO A JSON MAP
  /// Converts this [TeamData] instance into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'team_name': teamName,
      'team_location': teamLocation,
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

  Future<void> createTeam({required String teamName, required String teamLocation}) async {
    final teamData = TeamData(
      teamName: teamName,
      teamLocation: teamLocation,
    );
    await _teamDataService.createTeam(teamData);
  }
}
/// ---------------------------------------------------------------------------------------------
// ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Data Model: END