// team_data.dart

import '/Services/team_services.dart';

class TeamData {
  final int? id;
  final DateTime? createdAt;
  final String name;
  final String location;
  final String? logo;
  final String? year;

  TeamData({
    this.id,
    this.createdAt,
    required this.name,
    required this.location,
    this.logo,
    this.year,
  });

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

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'logo': logo,
      'year': year,
    };
  }
}

class MyTeamViewModel {
  final TeamDataService _teamDataService = TeamDataService();

  Future<TeamData?> getTeam() async {
    final teams = await _teamDataService.getTeamData();
    if (teams.isNotEmpty) {
      return teams.first;
    }
    return null;
  }

  Future<TeamData> createTeam({
    required String name,
    required String location,
    String? logo,
    String? year,
  }) async {
    final teamData = TeamData(name: name, location: location, logo: logo, year: year);
    return await _teamDataService.createTeam(teamData);
  }

  Future<TeamData> updateTeam(TeamData teamData) async {
    return await _teamDataService.updateTeam(teamData);
  }
}
