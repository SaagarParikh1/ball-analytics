// offensive_data.dart (FOLDER LOCATION)
// Offensive Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/foundation.dart';
import '/Services/offensive_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Represents an offensive play's data structure in the application
class OffensiveData {
  /// Unique identifier for the offensive play
  final String? id;
  
  /// Timestamp when the offensive play was created
  final DateTime? createdAt;
  
  /// Personnel package for the play
  String? personnel;
  
  /// Formation type
  String? formation;
  
  /// Formation adjustment
  String? adjustment;
  
  /// Pre-snap shift
  String? shift;
  
  /// Pre-snap motion
  String? motion;
  
  /// Run play call
  String? run;
  
  /// Pass protection scheme
  String? protection;
  
  /// Pass play call
  String? pass;
  
  /// Special offensive play
  String? special;
  
  /// ID of the team this offensive play belongs to
  final String team_id;

  /// Creates a new OffensiveData instance
  OffensiveData({
    this.id,
    this.createdAt,
    this.personnel,
    this.formation,
    this.adjustment,
    this.shift,
    this.motion,
    this.run,
    this.protection,
    this.pass,
    this.special,
    this.team_id = '',
  });

  /// Creates an OffensiveData instance from a JSON map
  factory OffensiveData.fromJson(Map<String, dynamic> json) {
    return OffensiveData(
      id: json['id']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      personnel: json['personnel']?.toString(),
      formation: json['formation']?.toString(),
      adjustment: json['adjustment']?.toString(),
      shift: json['shift']?.toString(),
      motion: json['motion']?.toString(),
      run: json['run']?.toString(),
      protection: json['protection']?.toString(),
      pass: json['pass']?.toString(),
      special: json['special']?.toString(),
      team_id: json['team_id']?.toString() ?? '',
    );
  }

  /// Converts the OffensiveData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'personnel': personnel,
      'formation': formation,
      'adjustment': adjustment,
      'shift': shift,
      'motion': motion,
      'run': run,
      'protection': protection,
      'pass': pass,
      'special': special,
      'team_id': team_id,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. VIEW MODEL FOR OFFENSIVE DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Handles business logic for offensive play data operations
class OffensiveViewModel {
  /// Service for offensive data operations
  final OffensiveDataService _offensiveDataService = OffensiveDataService();

  /// Retrieves all offensive plays for a team
  /// 
  /// [team] The team ID to fetch plays for
  /// Returns a list of [OffensiveData] objects
  Future<List<OffensiveData?>> getOffensiveData(String team) async {
    try {
      return await _offensiveDataService.getOffensiveData(team);
    } catch (e) {
      debugPrint('Error fetching Offensive data model: $e');
      return [];
    }
  }

  /// Creates a new offensive play
  /// 
  /// [personnel] The personnel package
  /// [formation] The formation type
  /// [adjustment] The formation adjustment
  /// [shift] The pre-snap shift
  /// [motion] The pre-snap motion
  /// [run] The run play call
  /// [protection] The pass protection scheme
  /// [pass] The pass play call
  /// [special] The special offensive play
  /// [team_id] The ID of the team this play belongs to
  Future<OffensiveData> createOffensivePlay({
    String? personnel,
    String? formation,
    String? adjustment,
    String? shift,
    String? motion,
    String? run,
    String? protection,
    String? pass,
    String? special,
    String? team_id,
  }) async {
    final offensiveData = OffensiveData(
      personnel: personnel,
      formation: formation,
      adjustment: adjustment,
      shift: shift,
      motion: motion,
      run: run,
      protection: protection,
      pass: pass,
      special: special,
      team_id: team_id!,
    );
    return await _offensiveDataService.createOffensivePlay(offensiveData);
  }

  /// Updates an existing offensive play
  /// 
  /// [offensiveData] The updated offensive play data
  Future<OffensiveData> updateOffensivePlay(OffensiveData offensiveData) async {
    return await _offensiveDataService.updateOffensivePlay(offensiveData);
  }

  /// Deletes an offensive play
  /// 
  /// [playId] The ID of the play to delete
  Future<void> deleteOffensivePlay(String playId) async {
    await _offensiveDataService.deleteOffensivePlay(playId);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Offensive Data Models: END
