// team_data.dart (FOLDER LOCATION)
// Team Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '../Services/team_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Represents a team's data structure in the application
class TeamData {
  /// Unique identifier for the team
  final String? id;
  
  /// Timestamp when the team was created
  final DateTime? createdAt;
  
  /// Name of the team
  final String name;
  
  /// Location of the team
  final String location;
  
  /// URL or path to the team's logo
  final String? logo;
  
  /// Year or season identifier
  final String? year;

  /// Creates a new TeamData instance
  TeamData({
    this.id,
    this.createdAt,
    required this.name,
    required this.location,
    this.logo,
    this.year,
  });

  /// Creates a TeamData instance from a JSON map
  factory TeamData.fromJson(Map<String, dynamic> json) {
    return TeamData(
      id: json['id'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      location: json['location'] as String,
      logo: json['logo'] as String?,
      year: json['year'] as String?,
    );
  }

  /// Converts the TeamData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_at': createdAt?.toIso8601String(),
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
// 3. VIEW MODEL FOR TEAM DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Handles business logic for team data operations
class MyTeamViewModel {
  final TeamDataService _teamDataService = TeamDataService();

  /// Retrieves the first team from the database
  /// Returns null if no teams are found
  Future<TeamData?> getTeam() async {
    final teams = await _teamDataService.getTeamData();
    if (teams.isNotEmpty) {
      return teams.first;
    }
    return null;
  }

  /// Retrieves the current team's ID
  Future<String?> getTeamID() async {
    return await _teamDataService.getCurrTeamID();
  }

  /// Retrieves team data by ID
  /// [id] The team ID to search for
  Future<List<TeamData>> getTeamDataByID(String id) async {
    return await _teamDataService.getTeamDataByID(id);
  }

  /// Creates a new team
  /// [name] The name of the team
  /// [location] The location of the team
  /// [logo] Optional URL or path to the team's logo
  /// [year] Optional year or season identifier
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

  /// Updates an existing team
  /// [teamData] The updated team data
  Future<TeamData> updateTeam(TeamData teamData) async {
    return await _teamDataService.updateTeam(teamData);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Data Models: END