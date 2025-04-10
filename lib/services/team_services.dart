// team_services.dart
// Team Services: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:supabase_flutter/supabase_flutter.dart';
import '../Models/team_data.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. SERVICE CLASS FOR TEAM DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Service class that handles all team-related database operations
class TeamDataService {
  /// Supabase client instance for database operations
  final SupabaseClient _client = Supabase.instance.client;

  /// Creates a new team and associates it with the current user
  /// 
  /// [teamData] The team data to be created
  /// Throws [Exception] if user is not logged in or team creation fails
  Future<TeamData> createTeam(TeamData teamData) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('No user is logged in.');
    }

    try {
      final response = await _client
          .from('team_data')
          .insert(teamData.toJson())
          .select()
          .maybeSingle();

      if (response == null) {
        throw Exception('Failed to create team');
      }

      final String teamId = response['id'];

      final updateResponse = await _client
          .from('profiles')
          .update({'team_id': teamId})
          .eq('id', user.id);

      if (updateResponse == null) {
        throw Exception('Failed to update user profile with team_id.');
      }

      return TeamData.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Error creating team: $e');
    }
  }

  /// Retrieves all teams from the database
  /// 
  /// Returns a list of [TeamData] objects
  /// Throws [Exception] if the database query fails
  Future<List<TeamData>> getTeamData() async {
    try {
      final response = await _client.from('team_data').select();
      final data = response as List<dynamic>;
      return data
          .map((json) => TeamData.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching teams: $e');
    }
  }

  /// Retrieves a specific team by its ID
  /// 
  /// [id] The ID of the team to retrieve
  /// Returns a list of [TeamData] objects (should contain only one item)
  /// Throws [Exception] if the database query fails
  Future<List<TeamData>> getTeamDataByID(String id) async {
    try {
      final response = await _client.from('team_data').select().eq('id', id);
      final data = response as List<dynamic>;
      return data
          .map((json) => TeamData.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching team by ID: $e');
    }
  }

  /// Updates an existing team
  /// 
  /// [teamData] The updated team data
  /// Throws [Exception] if team ID is null or update fails
  Future<TeamData> updateTeam(TeamData teamData) async {
    if (teamData.id == null) {
      throw Exception('Team id cannot be null when updating a team.');
    }

    try {
      final response = await _client
          .from('team_data')
          .update(teamData.toJson())
          .eq('id', teamData.id!)
          .select()
          .maybeSingle();

      if (response == null) {
        throw Exception('Failed to update team');
      }
      return TeamData.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Error updating team: $e');
    }
  }

  /// Deletes a team from the database
  /// 
  /// [id] The ID of the team to delete
  /// Throws [Exception] if the deletion fails
  Future<void> deleteTeam(String id) async {
    try {
      await _client.from('team_data').delete().eq('id', id);
    } catch (e) {
      throw Exception('Error deleting team: $e');
    }
  }

  /// Retrieves the team ID associated with the current user
  /// 
  /// Returns the team ID if found, null otherwise
  /// Throws [Exception] if user is not logged in
  Future<String?> getCurrTeamID() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('No user is logged in.');
    }

    try {
      final profileResponse = await _client
          .from('profiles')
          .select('team_id')
          .eq('id', user.id)
          .maybeSingle();

      if (profileResponse == null) {
        return null;
      }

      return profileResponse['team_id'];
    } catch (e) {
      throw Exception('Error fetching team ID: $e');
    }
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Services: END
