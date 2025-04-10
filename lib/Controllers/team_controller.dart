// team_controller.dart (FOLDER LOCATION)
// Team Controllers: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. IMPORT MODELS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/Models/opponent_data.dart';
import '/Models/schedule_data.dart';
import '/Models/team_data.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. TEAM CONTROLLER =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Controller for managing team-related operations and state
class MyTeamController extends ChangeNotifier {
  /// Form key for team information form
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  /// Controller for team name input
  final TextEditingController teamNameController = TextEditingController();

  /// Controller for team location input
  final TextEditingController teamLocationController = TextEditingController();

  /// Controller for team year input
  final TextEditingController teamYearController = TextEditingController();

  /// Controller for team logo input
  final TextEditingController teamLogoController = TextEditingController();

  /// Current team data
  TeamData? myTeam;

  /// List of opponents
  List<OpponentData> opponents = [];

  /// List of schedules
  List<ScheduleData> schedules = [];

  /// Current team ID
  String? teamId;

  /// List of team data responses
  List<TeamData> teamResponse = <TeamData>[];

  /// View model for team operations
  final MyTeamViewModel teamViewModel = MyTeamViewModel();

  /// View model for opponent operations
  final OpponentViewModel opponentViewModel = OpponentViewModel();

  /// View model for schedule operations
  final ScheduleViewModel scheduleViewModel = ScheduleViewModel();

  /// Fetches team data and related information
  /// 
  /// This method:
  /// 1. Gets the current team ID
  /// 2. Fetches team data using the ID
  /// 3. Updates the UI controllers with team data
  /// 4. Fetches related opponents and schedules
  Future<void> fetchTeamData() async {
    teamId = await teamViewModel.getTeamID();

    if (teamId != null) {
      teamResponse = await teamViewModel.getTeamDataByID(teamId ?? '');
    }

    if (teamResponse.isNotEmpty) {
      myTeam = teamResponse.first;
      teamNameController.text = myTeam!.name;
      teamLocationController.text = myTeam!.location;
      teamYearController.text = myTeam!.year ?? '';
      teamLogoController.text = myTeam!.logo ?? '';

      await fetchOpponents();
      await fetchSchedules();
      notifyListeners();
    }
  }

  /// Fetches opponents for the current team
  /// 
  /// Retrieves opponent data from Supabase and updates the local state
  Future<void> fetchOpponents() async {
    try {
      final response = await Supabase.instance.client
          .from('opponent_data')
          .select()
          .eq('team_id', teamId ?? '');
      opponents = response
          .map((json) => OpponentData.fromJson(json as Map<String, dynamic>))
          .toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching opponents: $e');
    }
  }

  /// Fetches schedules for the current team
  /// 
  /// Retrieves schedule data from Supabase and updates the local state
  Future<void> fetchSchedules() async {
    try {
      final response = await Supabase.instance.client
          .from('schedule_data')
          .select()
          .eq('team_id', teamId ?? '');

      schedules = response
          .map((json) => ScheduleData.fromJson(json as Map<String, dynamic>))
          .toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching schedules: $e');
    }
  }

  /// Creates or updates team data
  /// 
  /// This method:
  /// 1. Gets values from text controllers
  /// 2. Creates a new team if none exists
  /// 3. Updates existing team if one exists
  /// 4. Updates local state with the result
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
      debugPrint('Error creating/updating team: $e');
    }
  }

  @override
  void dispose() {
    teamNameController.dispose();
    teamLocationController.dispose();
    teamYearController.dispose();
    teamLogoController.dispose();
    super.dispose();
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Controllers: END