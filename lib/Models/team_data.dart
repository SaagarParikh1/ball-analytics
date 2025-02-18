// Team Data Model: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:supabase_flutter/supabase_flutter.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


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
// 3. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class TeamDataService {
  final SupabaseClient _client = Supabase.instance.client;

  /// Inserts a new team into the `team_data` table.
  Future<TeamData> createTeam(TeamData teamData) async {
    final response = await _client
        .from('team_data')
        .insert(teamData.toJson())
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create team");
    }
    return TeamData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all team rows from the `team_data` table.
  Future<List<TeamData>> getTeamData() async {
    final response = await _client.from('team_data').select();
    final data = response as List<dynamic>;
    return data
        .map((json) => TeamData.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Updates an existing team row in the `team_data` table.
  Future<TeamData> updateTeam(TeamData teamData) async {
    if (teamData.id == null) {
      throw Exception('Team id cannot be null when updating a team.');
    }
    final response = await _client
        .from('team_data')
        .update(teamData.toJson())
        .eq('id', teamData.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update team");
    }
    return TeamData.fromJson(response as Map<String, dynamic>);
  }

  /// Deletes a team row from the `team_data` table using its [id].
  Future<void> deleteTeam(int id) async {
    await _client.from('team_data').delete().eq('id', id);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// Team Data Model: END