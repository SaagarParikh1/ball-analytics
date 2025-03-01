// game_data.dart
// A model for storing all fields: game data, offensive data, and defensive data,
// in the "game_data" table on Supabase.

class GameData {
  // Primary key, timestamps
  final String? id;
  final DateTime? createdAt;

  // -------- Game Data --------
  final int? playNumber;
  final int? driveNumber;
  final int? quarter;
  // yardline can store the + or - sign, e.g. "+40" or "-30"
  final String? yardline;
  final String? hash; // L, LM, M, RM, R
  final int? down; // 1-4
  final int? distance;
  final bool? flag;
  final String? result; // Touchdown, Sack, Fumble, Interception, First-Down, etc.

  // -------- Offensive Data --------
  final String? personnel;
  final String? formation;
  final String? adjustment;
  final String? shift;
  final String? motion;
  final String? run;
  final String? protection;
  final String? pass;
  final String? specialOffense;
  final bool? passCompleted; // pass completed?

  // -------- Defensive Data --------
  final String? scheme;
  final String? box;
  final String? front;
  final String? stunt;
  final String? blitz;
  final String? coverage;
  final String? specialDefense;

  // Team Id - so we only see data for the user's team
  final String teamId;

  GameData({
    this.id,
    this.createdAt,
    this.playNumber,
    this.driveNumber,
    this.quarter,
    this.yardline,
    this.hash,
    this.down,
    this.distance,
    this.flag,
    this.result,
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

  // Convert JSON from Supabase into our GameData object
  factory GameData.fromJson(Map<String, dynamic> json) {
    return GameData(
      id: json['id']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      playNumber: json['play_number'],
      driveNumber: json['drive_number'],
      quarter: json['quarter'],
      yardline: json['yardline'],
      hash: json['hash'],
      down: json['down'],
      distance: json['distance'],
      flag: json['flag'],
      result: json['result'],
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

  // Convert this object into JSON that Supabase understands
  Map<String, dynamic> toJson() {
    return {
      'play_number': playNumber,
      'drive_number': driveNumber,
      'quarter': quarter,
      'yardline': yardline,
      'hash': hash,
      'down': down,
      'distance': distance,
      'flag': flag,
      'result': result,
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
