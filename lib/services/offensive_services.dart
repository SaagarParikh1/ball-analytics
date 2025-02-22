
// offensive_services.dart (FOLDER LOCATION)
// Offensive Services: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:supabase_flutter/supabase_flutter.dart'; // Connects Flutter with Supabase to App
// 1.2 IMPORT MODELS
import '/Models/offensive_data.dart';         // Imports Model Team Data to Connect with Supabase
import '/Models/team_data.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class OffensiveDataService {
  final SupabaseClient _client = Supabase.instance.client;



  /// Inserts a new play into the `offensive_data` table.
  Future<OffensiveData> createOffensivePlay(OffensiveData offensiveData) async {
    final response = await _client
        .from('offensive_data')
        .insert(offensiveData.toJson())
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create offensive play");
    }
    return OffensiveData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all play rows from the `offensive_data` table.
  Future<List<OffensiveData>> getOffensiveData(String team) async {
    final response = await _client.from('offensive_data').select().eq('team_id', team);
    final data = response as List<dynamic>;
    return data
        .map((json) => OffensiveData.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Updates an existing team row in the `team_data` table.
  Future<OffensiveData> updateOffensivePlay(OffensiveData offensiveData) async {
    if (offensiveData.id == null) {
      throw Exception('Offensive Play id cannot be null when updating a team.');
    }
    final response = await _client
        .from('offensive_data')
        .update(offensiveData.toJson())
        .eq('id', offensiveData.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update team");
    }
    return OffensiveData.fromJson(response as Map<String, dynamic>);
  }

  /// Deletes a team row from the `team_data` table using its [id].
  Future<void> deleteOffensivePlay(int id) async {
    await _client.from('offensive_data').delete().eq('id', id);
  }
}

/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// +FILE+ Services: END
