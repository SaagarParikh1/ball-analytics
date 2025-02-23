
// offensive_controller.dart (FOLDER LOCATION)
// Offensive Controller: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES AND MODELS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; 
// 1.2 IMPORT MODELS
import '/Models/offensive_data.dart';
import '/Models/team_data.dart';

/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CONTROLS LOGIC AND FUNCTIONS BEHIND DATA MODELS AND USER INTERFACE =-=-=-=-=-=-=-=-=-=-=-=-
// 2.1 Define Controller Class and Define Variables
class OffensiveController extends ChangeNotifier {
  // TextEditingControllers for team info
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController personnelController = TextEditingController();
  final TextEditingController formationController = TextEditingController();
  final TextEditingController adjustmentController = TextEditingController();
  final TextEditingController shiftController = TextEditingController();
  final TextEditingController motionController = TextEditingController();
  final TextEditingController runController = TextEditingController();
  final TextEditingController protectionController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController specialController = TextEditingController();


// 2.2 Add Local State Variables (IMPORTED FROM DATA MODELS)
  OffensiveData? myOffense;
  String? teamId;
  String? offenseId;
  List<OffensiveData?> offense = <OffensiveData>[];


// 2.3 Create View Model Instances
  final OffensiveViewModel offensiveViewModel = OffensiveViewModel();
  final MyTeamViewModel teamViewModel = MyTeamViewModel();

// 2.4 FUNCTIONS: Fetch Data from SUPABASE (SUPABASE->SERVICES->MODELS->CONTROLLERS->UI)
  // 2.4.1 Fetches Offensive Data
  Future<void> fetchOffensiveData() async {
    try {
      teamId = await teamViewModel.getTeamID();
      offense = await offensiveViewModel.getOffensiveData(teamId ?? '');
      // if (offense != null) {
      //   myOffense = offense;
      //   personnelController.text = offense.personnel!;
      //   formationController.text = offense.formation!;
      //   adjustmentController.text = offense.adjustment!;
      //   shiftController.tex  t = offense.shift!;
      //   motionController.text = offense.motion!;
      //   runController.text = offense.run!;
      //   protectionController.text = offense.protection!;
      //   passController.text = offense.pass!;
      //   specialController.text = offense.special!;
      //   notifyListeners();
      // }
    } catch (e) {
      print('Error fetching Offensive data: $e');
    }
  }


// 2.5 FUNCTIONS Creates or Updates to SUPABASE (UI->CONTROLLERS->MODELS->SERVICES->SUPABASE)
  // 2.5.1 Sends Team Data
  Future<void> createOrUpdateOffensivePlay() async {
    final personnel = personnelController.text.trim();
    final formation = formationController.text.trim();
    final adjustment = adjustmentController.text.trim();
    final shift = shiftController.text.trim();
    final motion = motionController.text.trim();
    final run = runController.text.trim();
    final protection = protectionController.text.trim();
    final pass = passController.text.trim();
    final special = specialController.text.trim();


    try {
      if (myOffense == null) {
        final newOffense = await offensiveViewModel.createOffensivePlay(
          personnel: personnel,
          formation: formation,
          adjustment: adjustment,
          shift: shift,
          motion: motion,
          run: run,
          protection: protection,
          pass: pass,
          special: special,
          team_id: teamId,
        );
        myOffense = newOffense;
      } else {
        final updatedOffense = OffensiveData(
          id: myOffense!.id,
          createdAt: myOffense!.createdAt,
          personnel: personnel,
          formation: formation,
          adjustment: adjustment,
          shift: shift,
          motion: motion,
          run: run,
          protection: protection,
          pass: pass,
          special: special,
          team_id: teamId ?? '', 
        );
        final result = await offensiveViewModel.updateOffensivePlay(updatedOffense);
        myOffense = result;
      }
      notifyListeners();
    } catch (e) {
      print('Error creating/updating Offensive Play: $e');
      // Optionally, you could propagate this error to the UI
    }
  }

// 2.6 Dispose Controllers when Done with Functions and Logic
  @override
  void dispose() {
    // Dispose your controllers when done
    personnelController.dispose();
    formationController.dispose();
    adjustmentController.dispose();
    shiftController.dispose();
    motionController.dispose();
    runController.dispose();
    protectionController.dispose();
    passController.dispose();
    specialController.dispose();
    super.dispose();
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Controllers: END
