// opponent_data.dart
// Opponent Data Model: START

import '/Services/opponent_services.dart';

class OpponentData {
  final int? id;
  final DateTime? createdAt;
  final String name;
  final String? year;

  OpponentData({
    this.id,
    this.createdAt,
    required this.name,
    this.year,
  });

  factory OpponentData.fromJson(Map<String, dynamic> json) {
    return OpponentData(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      year: json['year'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'year': year,
    };
  }
}

class OpponentViewModel {
  final OpponentService _opponentService = OpponentService();

  Future<OpponentData> createOpponent(OpponentData data) async {
    return _opponentService.createOpponent(data);
  }

  Future<List<OpponentData>> getOpponents() async {
    return _opponentService.getOpponentData();
  }

  // etc. for update, delete
}
