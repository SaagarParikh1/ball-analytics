// film_services.dart
// Provides methods to create/read data in the "game_data" table.

import 'package:supabase_flutter/supabase_flutter.dart';
import '/Models/game_data.dart';

class FilmDataService {
  final SupabaseClient _client = Supabase.instance.client;

  // Insert a new play into "game_data" table.
  Future<GameData> createGameData(GameData data) async {
    try {
      final response = await _client
          .from('game_data')
          .insert(data.toJson())
          .select()
          .maybeSingle();

      if (response == null) {
        throw Exception('Failed to insert play into game_data table.');
      }

      return GameData.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  // Fetch all plays from the "game_data" table for this team_id.
  Future<List<GameData>> getAllGameData(String teamId) async {
    try {
      final response = await _client
          .from('game_data')
          .select()
          .eq('team_id', teamId)
          .order('created_at', ascending: true);

      if (response is List) {
        return response.map((item) {
          // Create a new map with all values properly converted
          final Map<String, dynamic> convertedItem = {};
          
          if (item is Map<String, dynamic>) {
            // Convert all values to their expected types
            item.forEach((key, value) {
              if (key == 'id') {
                // Ensure ID is always a string
                convertedItem[key] = value != null ? value.toString() : null;
              } else if (key == 'created_at' && value != null) {
                // Handle date fields
                convertedItem[key] = value;
              } else {
                // Pass through other values as is
                convertedItem[key] = value;
              }
            });
            
            return GameData.fromJson(convertedItem);
          }
          return GameData.fromJson({});
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // (Optional) If you want to allow editing a saved play
  Future<GameData> updateGameData(GameData data) async {
    if (data.id == null) {
      throw Exception('No ID found. Cannot update a record without an ID.');
    }
    final response = await _client
        .from('game_data')
        .update(data.toJson())
        .eq('id', data.id as Object)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception('Failed to update game_data row.');
    }
    return GameData.fromJson(response as Map<String, dynamic>);
  }

  // (Optional) If you want to allow deletion
  Future<void> deleteGameData(String id) async {
    await _client.from('game_data').delete().eq('id', id);
  }
}
