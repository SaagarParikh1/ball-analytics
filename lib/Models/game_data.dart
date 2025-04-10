// game_data.dart (FOLDER LOCATION)
// Game Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// No imports needed for this model
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Represents a game's data structure in the application, combining game data, offensive data,
/// and defensive data in the "game_data" table on Supabase.
class GameData {
  // Primary key and timestamps
  /// Unique identifier for the game
  final String? id;
  
  /// Timestamp when the game was created
  final DateTime? createdAt;

  // Game Data
  /// Play number in the game
  final int? playNumber;
  
  /// Drive number in the game
  final int? drive;
  
  /// Quarter number (1-4)
  final int? quarter;
  
  /// Yardline with + or - sign (e.g. "+40" or "-30")
  final String? yardline;
  
  /// Hash mark position (L, LM, M, RM, R)
  final String? hash;
  
  /// Down number (1-4)
  final int? down;
  
  /// Distance to first down
  final int? distance;
  
  /// Whether there was a flag on the play
  final bool? flag;

  // Offensive Data
  /// Personnel package
  final String? personnel;
  
  /// Formation type
  final String? formation;
  
  /// Formation adjustment
  final String? adjustment;
  
  /// Pre-snap shift
  final String? shift;
  
  /// Pre-snap motion
  final String? motion;
  
  /// Run play call
  final String? run;
  
  /// Pass protection scheme
  final String? protection;
  
  /// Pass play call
  final String? pass;
  
  /// Special offensive play
  final String? specialOffense;
  
  /// Whether the pass was completed
  final bool? passCompleted;

  // Defensive Data
  /// Defensive scheme
  final String? scheme;
  
  /// Box count
  final String? box;
  
  /// Defensive front
  final String? front;
  
  /// Defensive line stunt
  final String? stunt;
  
  /// Blitz call
  final String? blitz;
  
  /// Coverage call
  final String? coverage;
  
  /// Special defensive play
  final String? specialDefense;

  /// ID of the team this game belongs to
  final String teamId;

  /// Creates a new GameData instance
  GameData({
    this.id,
    this.createdAt,
    this.playNumber,
    this.drive,
    this.quarter,
    this.yardline,
    this.hash,
    this.down,
    this.distance,
    this.flag,
    this.personnel,
    this.formation,
    this.adjustment,
    this.shift,
    this.motion,
    this.run,
    this.protection,
    this.pass,
    this.specialOffense,
    this.passCompleted,
    this.scheme,
    this.box,
    this.front,
    this.stunt,
    this.blitz,
    this.coverage,
    this.specialDefense,
    this.teamId = '',
  });

  /// Creates a GameData instance from a JSON map
  factory GameData.fromJson(Map<String, dynamic> json) {
    return GameData(
      id: json['id'] != null ? json['id'].toString() : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      playNumber: json['play_number'],
      drive: json['drive'],
      quarter: json['quarter'],
      yardline: json['yardline'],
      hash: json['hash'],
      down: json['down'],
      distance: json['distance'],
      flag: json['flag'],
      personnel: json['personnel'],
      formation: json['formation'],
      adjustment: json['adjustment'],
      shift: json['shift'],
      motion: json['motion'],
      run: json['run'],
      protection: json['protection'],
      pass: json['pass'],
      specialOffense: json['special_offense'],
      passCompleted: json['pass_completed'],
      scheme: json['scheme'],
      box: json['box'],
      front: json['front'],
      stunt: json['stunt'],
      blitz: json['blitz'],
      coverage: json['coverage'],
      specialDefense: json['special_defense'],
      teamId: json['team_id'] ?? '',
    );
  }

  /// Converts the GameData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'play_number': playNumber,
      'drive': drive,
      'quarter': quarter,
      'yardline': yardline,
      'hash': hash,
      'down': down,
      'distance': distance,
      'flag': flag,
      'personnel': personnel,
      'formation': formation,
      'adjustment': adjustment,
      'shift': shift,
      'motion': motion,
      'run': run,
      'protection': protection,
      'pass': pass,
      'special_offense': specialOffense,
      'pass_completed': passCompleted,
      'scheme': scheme,
      'box': box,
      'front': front,
      'stunt': stunt,
      'blitz': blitz,
      'coverage': coverage,
      'special_defense': specialDefense,
      'team_id': teamId,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Game Data Models: END
