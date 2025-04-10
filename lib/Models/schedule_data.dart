// schedule_data.dart (FOLDER LOCATION)
// Schedule Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/Services/schedule_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Represents a schedule's data structure in the application
class ScheduleData {
  /// Unique identifier for the schedule
  final String? id;
  
  /// Timestamp when the schedule was created
  final DateTime? createdAt;
  
  /// Name of the opponent
  final String opponent;
  
  /// Date of the game
  final DateTime? date;
  
  /// Whether the game is home or away
  final bool? homeOrAway;
  
  /// Result of the game
  final String? result;
  
  /// Location of the game
  final String? location;
  
  /// URL or path to the opponent's logo
  final String? logo;

  /// Creates a new ScheduleData instance
  ScheduleData({
    this.id,
    this.createdAt,
    required this.opponent,
    this.date,
    this.homeOrAway,
    this.result,
    this.location,
    this.logo,
  });

  /// Creates a ScheduleData instance from a JSON map
  factory ScheduleData.fromJson(Map<String, dynamic> json) {
    return ScheduleData(
      id: json['id'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      opponent: json['opponent'] as String,
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      homeOrAway: json['home_or_away'] as bool?,
      result: json['result'] as String?,
      location: json['location'] as String?,
      logo: json['logo'] as String?
    );
  }

  /// Converts the ScheduleData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'opponent': opponent,
      'date': date?.toIso8601String(),
      'home_or_away': homeOrAway,
      'result': result,
      'location': location,
      'logo': logo,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. VIEW MODEL FOR SCHEDULE DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Handles business logic for schedule data operations
class ScheduleViewModel {
  /// Service for schedule data operations
  final ScheduleService _scheduleService = ScheduleService();

  /// Expose the service via a getter
  ScheduleService get scheduleService => _scheduleService;

  /// Retrieves all schedules from the database
  /// 
  /// Returns a list of [ScheduleData] objects
  Future<List<ScheduleData>> getSchedules() async {
    return await _scheduleService.getAllSchedules();
  }

  /// Creates a new schedule
  /// 
  /// [opponent] The name of the opponent
  /// [date] Optional date of the game
  /// [homeOrAway] Optional boolean indicating if the game is home or away
  /// [result] Optional result of the game
  /// [location] Optional location of the game
  Future<ScheduleData> createSchedule({
    required String opponent,
    DateTime? date,
    bool? homeOrAway,
    String? result,
    String? location,
  }) async {
    final schedule = ScheduleData(
      opponent: opponent,
      date: date,
      homeOrAway: homeOrAway,
      result: result,
      location: location,
    );
    return await _scheduleService.createSchedule(schedule);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Schedule Data Models: END
