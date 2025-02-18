// schedule_data.dart
// Schedule Data Model: START

import '/Services/schedule_services.dart';

class ScheduleData {
  final int? id;
  final DateTime? createdAt;
  final String opponent; // from OpponentData
  final DateTime? date;  // date/time of the game
  final bool? homeOrAway;
  final String? result;  // e.g. 'Win', 'Loss'
  final String? location; // optional if you want a separate location field
  // Add any other fields you like: 'type', 'time', etc.

  ScheduleData({
    this.id,
    this.createdAt,
    required this.opponent,
    this.date,
    this.homeOrAway,
    this.result,
    this.location,
  });

  factory ScheduleData.fromJson(Map<String, dynamic> json) {
    return ScheduleData(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      opponent: json['opponent'] as String,
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      homeOrAway: json['home_or_away'] as bool?,
      result: json['result'] as String?,
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'opponent': opponent,
      'date': date?.toIso8601String(),
      'home_or_away': homeOrAway,
      'result': result,
      'location': location,
    };
  }
}

class ScheduleViewModel {
  final ScheduleService _scheduleService = ScheduleService();

  Future<ScheduleData> createSchedule(ScheduleData data) async {
    return _scheduleService.createSchedule(data);
  }

  Future<List<ScheduleData>> getScheduleData() async {
    return _scheduleService.getAllSchedules();
  }

  // etc. for update, delete
}
