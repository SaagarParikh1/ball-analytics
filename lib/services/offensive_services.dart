// =============================================================================
// OFFENSIVE SERVICES
// Handles all offensive play data operations with Supabase
// =============================================================================

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:supabase_flutter/supabase_flutter.dart';
// 1.2 IMPORT MODELS
import '/Models/offensive_data.dart';         // Imports Model Team Data to Connect with Supabase
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
/// Service class that manages offensive play data operations with Supabase.
/// Handles CRUD operations for offensive plays and related sub-components.
class OffensiveDataService {
  final SupabaseClient _client = Supabase.instance.client;

  /// Adds a component (personnel, formation, etc.) to its respective table.
  /// 
  /// Parameters:
  /// - [component]: The name of the component table
  /// - [data]: The component data to add
  /// - [team_id]: The team ID to associate the component with
  /// 
  /// Throws an exception if the data already exists or if required fields are empty.
  Future<void> addComponent(String component, String data, String team_id) async {
    if (team_id.isEmpty) {
      throw Exception('Team ID cannot be empty.');
    }
    
    if (data.isEmpty) {
      throw Exception('Data cannot be empty.');
    }

    try {
      final response = await _client
          .from(component)
          .select()
          .eq(component, data)
          .eq('team_id', team_id)
          .maybeSingle();

      if (response == null) {
        await _client.from(component).insert({
          'team_id': team_id,
          component: data
        });
      } else {
        throw Exception('$component data already exists.');
      }
    } catch (e) {
      throw Exception('Failed to add $component: ${e.toString()}');
    }
  }

  /// Creates a new offensive play and its associated sub-components.
  /// 
  /// Parameters:
  /// - [offensiveData]: The offensive play data to create
  /// 
  /// Returns the created [OffensiveData] object.
  /// Throws an exception if creation fails.
  Future<OffensiveData> createOffensivePlay(OffensiveData offensiveData) async {
    try {
      final response = await _client
          .from('offensive_data')
          .insert(offensiveData.toJson())
          .select()
          .maybeSingle();

      if (response == null) {
        throw Exception("Failed to create offensive play");
      }

      await updateOffensiveSubData(offensiveData);
      return OffensiveData.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to create offensive play: ${e.toString()}');
    }
  }

  /// Retrieves all offensive plays for a specific team.
  /// 
  /// Parameters:
  /// - [team]: The team ID to fetch plays for
  /// 
  /// Returns a list of [OffensiveData] objects.
  /// Returns an empty list if no data is found or if an error occurs.
  Future<List<OffensiveData>> getOffensiveData(String team) async {
    try {
      final response = await _client
          .from('offensive_data')
          .select()
          .eq('team_id', team);
      
      final data = response as List<dynamic>;
      return data
          .map((json) => OffensiveData.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching Offensive data: $e');
      return [];
    }
  }

  /// Updates an existing offensive play and its sub-components.
  /// 
  /// Parameters:
  /// - [offensiveData]: The offensive play data to update
  /// 
  /// Returns the updated [OffensiveData] object.
  /// Throws an exception if the update fails or if the ID is null.
  Future<OffensiveData> updateOffensivePlay(OffensiveData offensiveData) async {
    if (offensiveData.id == null) {
      throw Exception('Offensive Play ID cannot be null when updating.');
    }

    try {
      final response = await _client
          .from('offensive_data')
          .update(offensiveData.toJson())
          .eq('id', offensiveData.id!)
          .select()
          .maybeSingle();

      if (response == null) {
        throw Exception("Failed to update offensive play");
      }

      await updateOffensiveSubData(offensiveData);
      return OffensiveData.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to update offensive play: ${e.toString()}');
    }
  }

  /// Updates or creates sub-components associated with an offensive play.
  /// This includes personnel, formation, adjustment, shift, motion, etc.
  /// 
  /// Parameters:
  /// - [offensiveData]: The offensive play data containing sub-components
  /// 
  /// Throws an exception if the team ID is null or if updates fail.
  Future<void> updateOffensiveSubData(OffensiveData offensiveData) async {
    if (offensiveData.team_id == null) {
      throw Exception('Team ID cannot be null when updating sub-components.');
    }

    final components = {
      'personnel': offensiveData.personnel ?? '',
      'formation': offensiveData.formation ?? '',
      'adjustment': offensiveData.adjustment ?? '',
      'shift': offensiveData.shift ?? '',
      'motion': offensiveData.motion ?? '',
      'run': offensiveData.run ?? '',
      'protection': offensiveData.protection ?? '',
      'pass': offensiveData.pass ?? '',
      'special_offense': offensiveData.special ?? ''
    };

    for (var entry in components.entries) {
      if (entry.value.isNotEmpty) {
        try {
          final response = await _client
              .from(entry.key)
              .select(entry.key)
              .eq(entry.key, entry.value)
              .eq('team_id', offensiveData.team_id)
              .maybeSingle();

          if (response == null) {
            await _client.from(entry.key).insert({
              entry.key: entry.value,
              'team_id': offensiveData.team_id
            });
          }
        } catch (e) {
          print('Warning: Failed to update ${entry.key}: ${e.toString()}');
          // Continue with other components even if one fails
          continue;
        }
      }
    }
  }

  /// Deletes a team row from the `team_data` table using its [id].
  Future<void> deleteOffensivePlay(String id) async {
    await _client.from('offensive_data').delete().eq('id', id);
  }
}



/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// +FILE+ Services: END
