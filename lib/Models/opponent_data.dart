// opponent_data.dart (FOLDER LOCATION)
// Opponent Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/Services/opponent_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Represents an opponent's data structure in the application
class OpponentData {
  /// Unique identifier for the opponent
  final String? id;
  
  /// Timestamp when the opponent was created
  final DateTime? createdAt;
  
  /// Name of the opponent
  final String name;
  
  /// Year or season identifier
  final String? year;
  
  /// ID of the team this opponent belongs to
  final String? team_id;
  
  /// URL or path to the opponent's logo
  final String? logo;

  /// Creates a new OpponentData instance
  OpponentData({
    this.id,
    this.createdAt,
    required this.name,
    this.year,
    this.team_id,
    this.logo,
  });

  /// Creates an OpponentData instance from a JSON map
  factory OpponentData.fromJson(Map<String, dynamic> json) {
    return OpponentData(
      id: json['id'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      year: json['year'] as String?,
      team_id: json['team_id'] as String?,
      logo: json['logo'] as String?,
    );
  }

  /// Converts the OpponentData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'year': year,
      'team_id': team_id,
      'logo': logo,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. VIEW MODEL FOR OPPONENT DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Handles business logic for opponent data operations
class OpponentViewModel {
  /// Service for opponent data operations
  final OpponentService _opponentService = OpponentService();

  /// Expose the service via a getter
  OpponentService get opponentService => _opponentService;

  /// Retrieves all opponents from the database
  /// 
  /// Returns a list of [OpponentData] objects
  Future<List<OpponentData>> getOpponents() async {
    return await _opponentService.getOpponentData();
  }

  /// Creates a new opponent
  /// 
  /// [name] The name of the opponent
  /// [year] Optional year or season identifier
  /// [logo] Optional URL or path to the opponent's logo
  Future<OpponentData> createOpponent({
    required String name,
    String? year,
    String? logo,
  }) async {
    final opponent = OpponentData(
      name: name, 
      year: year, 
      logo: logo,
    );
    return await _opponentService.createOpponent(opponent);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Opponent Data Models: END
