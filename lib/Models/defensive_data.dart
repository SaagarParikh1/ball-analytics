// defensive_data.dart (FOLDER LOCATION)
// Defensive Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/foundation.dart';
import '/Services/defensive_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Represents a defensive play's data structure in the application
class DefensiveData {
  /// Unique identifier for the defensive play
  final String? id;
  
  /// Timestamp when the defensive play was created
  final DateTime? createdAt;
  
  /// Defensive scheme
  String? scheme;
  
  /// Box count
  String? box;
  
  /// Defensive front
  String? front;
  
  /// Defensive line stunt
  String? stunt;
  
  /// Blitz call
  String? blitz;
  
  /// Coverage call
  String? coverage;
  
  /// Special defensive play
  String? special;
  
  /// ID of the team this defensive play belongs to
  final String team_id;

  /// Creates a new DefensiveData instance
  DefensiveData({
    this.id,
    this.createdAt,
    this.scheme,
    this.box,
    this.front,
    this.stunt,
    this.blitz,
    this.coverage,
    this.special,
    this.team_id = '',
  });

  /// Creates a DefensiveData instance from a JSON map
  factory DefensiveData.fromJson(Map<String, dynamic> json) {
    return DefensiveData(
      id: json['id']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      scheme: json['scheme']?.toString(),
      box: json['box']?.toString(),
      front: json['front']?.toString(),
      stunt: json['stunt']?.toString(),
      blitz: json['blitz']?.toString(),
      coverage: json['coverage']?.toString(),
      special: json['special']?.toString(),
      team_id: json['team_id']?.toString() ?? '',
    );
  }

  /// Converts the DefensiveData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'scheme': scheme,
      'box': box,
      'front': front,
      'stunt': stunt,
      'blitz': blitz,
      'coverage': coverage,
      'special': special,
      'team_id': team_id,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. VIEW MODEL FOR DEFENSIVE DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Handles business logic for defensive play data operations
class DefensiveViewModel {
  /// Service for defensive data operations
  final DefensiveDataService _defensiveDataService = DefensiveDataService();

  /// Retrieves all defensive plays for a team
  /// 
  /// [team] The team ID to fetch plays for
  /// Returns a list of [DefensiveData] objects
  Future<List<DefensiveData?>> getDefensiveData(String team) async {
    try {
      return await _defensiveDataService.getDefensiveData(team);
    } catch (e) {
      debugPrint('Error fetching Defensive data model: $e');
      return [];
    }
  }

  /// Creates a new defensive play
  /// 
  /// [scheme] The defensive scheme
  /// [box] The box count
  /// [front] The defensive front
  /// [stunt] The defensive line stunt
  /// [blitz] The blitz call
  /// [coverage] The coverage call
  /// [special] The special defensive play
  /// [team_id] The ID of the team this play belongs to
  Future<DefensiveData> createDefensivePlay({
    String? scheme,
    String? box,
    String? front,
    String? stunt,
    String? blitz,
    String? coverage,
    String? special,
    String? team_id,
  }) async {
    final defensiveData = DefensiveData(
      scheme: scheme,
      box: box,
      front: front,
      stunt: stunt,
      blitz: blitz,
      coverage: coverage,
      special: special,
      team_id: team_id!,
    );
    return await _defensiveDataService.createDefensivePlay(defensiveData);
  }

  /// Updates an existing defensive play
  /// 
  /// [defensiveData] The updated defensive play data
  Future<DefensiveData> updateDefensivePlay(DefensiveData defensiveData) async {
    return await _defensiveDataService.updateDefensivePlay(defensiveData);
  }

  /// Deletes a defensive play
  /// 
  /// [playId] The ID of the play to delete
  Future<void> deleteDefensivePlay(String playId) async {
    await _defensiveDataService.deleteDefensivePlay(playId);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Defensive Data Models: END
