// team_data.dart

import 'package:flutter/material.dart';
import '/Models/opponent_data.dart';
import '/Models/schedule_data.dart';
import '/Services/team_services.dart';

class TeamData {
  final int? id;
  final DateTime? createdAt;
  final String name;
  final String location;
  final String? logo;
  final String? year;

  TeamData({
    this.id,
    this.createdAt,
    required this.name,
    required this.location,
    this.logo,
    this.year,
  });

  factory TeamData.fromJson(Map<String, dynamic> json) {
    return TeamData(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      location: json['location'] as String,
      logo: json['logo'] as String?,
      year: json['year'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'logo': logo,
      'year': year,
    };
  }
}

class MyTeamViewModel {
  final TeamDataService _teamDataService = TeamDataService();

  Future<TeamData?> getTeam() async {
    final teams = await _teamDataService.getTeamData();
    if (teams.isNotEmpty) {
      return teams.first;
    }
    return null;
  }

  Future<TeamData> createTeam({
    required String name,
    required String location,
    String? logo,
    String? year,
  }) async {
    final teamData = TeamData(name: name, location: location, logo: logo, year: year);
    return await _teamDataService.createTeam(teamData);
  }

  Future<TeamData> updateTeam(TeamData teamData) async {
    return await _teamDataService.updateTeam(teamData);
  }
}

class MyTeamController extends ChangeNotifier {
  // TextEditingControllers for team info
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController teamNameController = TextEditingController();
  final TextEditingController teamLocationController = TextEditingController();
  final TextEditingController teamYearController = TextEditingController();
  final TextEditingController teamLogoController = TextEditingController();

  // Local state variables
  TeamData? myTeam;
  List<OpponentData> opponents = [];
  List<ScheduleData> schedules = [];

  // Create view model instances
  final MyTeamViewModel teamViewModel = MyTeamViewModel();
  final OpponentViewModel opponentViewModel = OpponentViewModel();
  final ScheduleViewModel scheduleViewModel = ScheduleViewModel();

  /// Fetches the team data from the backend.
  Future<void> fetchTeamData() async {
    try {
      final team = await teamViewModel.getTeam();
      if (team != null) {
        myTeam = team;
        teamNameController.text = team.name;
        teamLocationController.text = team.location;
        teamYearController.text = team.year ?? '';
        teamLogoController.text = team.logo ?? '';
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching team data: $e');
    }
  }

  /// Fetches the opponents list.
  Future<void> fetchOpponents() async {
    try {
      opponents = await opponentViewModel.getOpponents();
      notifyListeners();
    } catch (e) {
      print('Error fetching opponents: $e');
    }
  }

  /// Fetches the schedules.
  Future<void> fetchSchedules() async {
    try {
      schedules = await scheduleViewModel.getSchedules();
      notifyListeners();
    } catch (e) {
      print('Error fetching schedules: $e');
    }
  }

  /// Creates or updates the team based on current controller values.
  Future<void> createOrUpdateTeam() async {
    final name = teamNameController.text.trim();
    final location = teamLocationController.text.trim();
    final year = teamYearController.text.trim();
    final logo = teamLogoController.text.trim();

    try {
      if (myTeam == null) {
        final newTeam = await teamViewModel.createTeam(
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        myTeam = newTeam;
      } else {
        final updatedTeam = TeamData(
          id: myTeam!.id,
          createdAt: myTeam!.createdAt,
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        final result = await teamViewModel.updateTeam(updatedTeam);
        myTeam = result;
      }
      notifyListeners();
    } catch (e) {
      print('Error creating/updating team: $e');
      // Optionally, you could propagate this error to the UI
    }
  }

  @override
  void dispose() {
    // Dispose your controllers when done
    teamNameController.dispose();
    teamLocationController.dispose();
    teamYearController.dispose();
    teamLogoController.dispose();
    super.dispose();
  }
}