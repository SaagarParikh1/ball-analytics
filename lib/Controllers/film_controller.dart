import 'package:flutter/material.dart';
import '/Services/film_services.dart';
import '/Services/team_services.dart';
import '/Models/game_data.dart';

class FilmController extends ChangeNotifier {
  final FilmDataService _filmDataService = FilmDataService();
  final TeamDataService _teamDataService = TeamDataService();

  List<GameData> plays = [];

  String? teamId;

  // Basic fields that appear in film.dart
  final TextEditingController playNumberCtrl = TextEditingController(text: '1');
  final TextEditingController driveNumberCtrl = TextEditingController();
  final TextEditingController quarterCtrl = TextEditingController();
  final TextEditingController yardlineCtrl = TextEditingController();
  final TextEditingController hashCtrl = TextEditingController();
  final TextEditingController downCtrl = TextEditingController();
  final TextEditingController distanceCtrl = TextEditingController();

  bool flagValue = false;

  final TextEditingController personnelCtrl = TextEditingController();
  final TextEditingController formationCtrl = TextEditingController();
  final TextEditingController adjustmentCtrl = TextEditingController();
  final TextEditingController shiftCtrl = TextEditingController();
  final TextEditingController motionCtrl = TextEditingController();
  final TextEditingController runCtrl = TextEditingController();
  final TextEditingController protectionCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController specialOffenseCtrl = TextEditingController();
  bool passCompletedValue = false;

  final TextEditingController schemeCtrl = TextEditingController();
  final TextEditingController boxCtrl = TextEditingController();
  final TextEditingController frontCtrl = TextEditingController();
  final TextEditingController stuntCtrl = TextEditingController();
  final TextEditingController blitzCtrl = TextEditingController();
  final TextEditingController coverageCtrl = TextEditingController();
  final TextEditingController specialDefenseCtrl = TextEditingController();

  // EXTRA fields for yardline toggles
  bool yardlinePlus = true;        // toggles plus vs minus
  int yardlineNumber = 0;          // 0..5, etc.

  // For distance > 15
  final TextEditingController distanceCustomCtrl = TextEditingController();

  // RECENT chips
  List<String> personnelRecent = [];
  List<String> formationRecent = [];
  List<String> adjustmentRecent = [];
  List<String> shiftRecent = [];
  List<String> motionRecent = [];
  List<String> runRecent = [];
  List<String> protectionRecent = [];
  List<String> passRecent = [];
  List<String> specialOffenseRecent = [];

  List<String> schemeRecent = [];
  List<String> boxRecent = [];
  List<String> frontRecent = [];
  List<String> stuntRecent = [];
  List<String> blitzRecent = [];
  List<String> coverageRecent = [];
  List<String> specialDefenseRecent = [];

  // Example add methods:
  void addPersonnel() {
    final val = personnelCtrl.text.trim();
    if (val.isNotEmpty && !personnelRecent.contains(val)) {
      personnelRecent.add(val);
      notifyListeners();
    }
  }

  void addFormation() {
    final val = formationCtrl.text.trim();
    if (val.isNotEmpty && !formationRecent.contains(val)) {
      formationRecent.add(val);
      notifyListeners();
    }
  }

  void addAdjustment() {
    final val = adjustmentCtrl.text.trim();
    if (val.isNotEmpty && !adjustmentRecent.contains(val)) {
      adjustmentRecent.add(val);
      notifyListeners();
    }
  }

  void addShift() {
    final val = shiftCtrl.text.trim();
    if (val.isNotEmpty && !shiftRecent.contains(val)) {
      shiftRecent.add(val);
      notifyListeners();
    }
  }

  void addMotion() {
    final val = motionCtrl.text.trim();
    if (val.isNotEmpty && !motionRecent.contains(val)) {
      motionRecent.add(val);
      notifyListeners();
    }
  }

  void addRun() {
    final val = runCtrl.text.trim();
    if (val.isNotEmpty && !runRecent.contains(val)) {
      runRecent.add(val);
      notifyListeners();
    }
  }

  void addProtection() {
    final val = protectionCtrl.text.trim();
    if (val.isNotEmpty && !protectionRecent.contains(val)) {
      protectionRecent.add(val);
      notifyListeners();
    }
  }

  void addPass() {
    final val = passCtrl.text.trim();
    if (val.isNotEmpty && !passRecent.contains(val)) {
      passRecent.add(val);
      notifyListeners();
    }
  }

  void addSpecialOffense() {
    final val = specialOffenseCtrl.text.trim();
    if (val.isNotEmpty && !specialOffenseRecent.contains(val)) {
      specialOffenseRecent.add(val);
      notifyListeners();
    }
  }

  void addScheme() {
    final val = schemeCtrl.text.trim();
    if (val.isNotEmpty && !schemeRecent.contains(val)) {
      schemeRecent.add(val);
      notifyListeners();
    }
  }

  void addBox() {
    final val = boxCtrl.text.trim();
    if (val.isNotEmpty && !boxRecent.contains(val)) {
      boxRecent.add(val);
      notifyListeners();
    }
  }

  void addFront() {
    final val = frontCtrl.text.trim();
    if (val.isNotEmpty && !frontRecent.contains(val)) {
      frontRecent.add(val);
      notifyListeners();
    }
  }

  void addStunt() {
    final val = stuntCtrl.text.trim();
    if (val.isNotEmpty && !stuntRecent.contains(val)) {
      stuntRecent.add(val);
      notifyListeners();
    }
  }

  void addBlitz() {
    final val = blitzCtrl.text.trim();
    if (val.isNotEmpty && !blitzRecent.contains(val)) {
      blitzRecent.add(val);
      notifyListeners();
    }
  }

  void addCoverage() {
    final val = coverageCtrl.text.trim();
    if (val.isNotEmpty && !coverageRecent.contains(val)) {
      coverageRecent.add(val);
      notifyListeners();
    }
  }

  void addSpecialDefense() {
    final val = specialDefenseCtrl.text.trim();
    if (val.isNotEmpty && !specialDefenseRecent.contains(val)) {
      specialDefenseRecent.add(val);
      notifyListeners();
    }
  }

  // ------------------ INIT / FETCH / SAVE -------------------
  Future<void> initController() async {
    print('Initializing FilmController...');
    teamId = await _teamDataService.getCurrTeamID();
    print('Team ID from initController: $teamId');
    if (teamId != null) {
      fetchAllPlays();
    } else {
      print('Warning: teamId is null after initialization');
    }
  }

  Future<void> fetchAllPlays() async {
    if (teamId == null) return;
    final result = await _filmDataService.getAllGameData(teamId!);
    plays = result;
    notifyListeners();
  }

  Future<void> savePlay() async {
    print('Attempting to save play...');
    print('Current teamId: $teamId');
    if (teamId == null) {
      print('Error: Cannot save play - teamId is null');
      return;
    }

    // Validate play number
    final playNumber = int.tryParse(playNumberCtrl.text);
    if (playNumber == null) {
      print('Error: Play number is required');
      return;
    }

    print('Creating new play data with play number: $playNumber');
    
    // Build the model from the current fields - all fields optional except playNumber
    final newData = GameData(
      teamId: teamId!,
      playNumber: playNumber,
      // Optional fields - only include if they have values
      drive: driveNumberCtrl.text.isNotEmpty ? int.tryParse(driveNumberCtrl.text) : null,
      quarter: quarterCtrl.text.isNotEmpty ? int.tryParse(quarterCtrl.text) : null,
      yardline: yardlineNumber > 0 
          ? (yardlinePlus ? '+${yardlineNumber.toString()}' : '-${yardlineNumber.toString()}')
          : null,
      hash: hashCtrl.text.isNotEmpty ? hashCtrl.text : null,
      down: downCtrl.text.isNotEmpty ? int.tryParse(downCtrl.text) : null,
      distance: distanceCtrl.text.isNotEmpty ? int.tryParse(distanceCtrl.text) : null,
      flag: flagValue,
      personnel: personnelCtrl.text.isNotEmpty ? personnelCtrl.text : null,
      formation: formationCtrl.text.isNotEmpty ? formationCtrl.text : null,
      adjustment: adjustmentCtrl.text.isNotEmpty ? adjustmentCtrl.text : null,
      shift: shiftCtrl.text.isNotEmpty ? shiftCtrl.text : null,
      motion: motionCtrl.text.isNotEmpty ? motionCtrl.text : null,
      run: runCtrl.text.isNotEmpty ? runCtrl.text : null,
      protection: protectionCtrl.text.isNotEmpty ? protectionCtrl.text : null,
      pass: passCtrl.text.isNotEmpty ? passCtrl.text : null,
      specialOffense: specialOffenseCtrl.text.isNotEmpty ? specialOffenseCtrl.text : null,
      passCompleted: passCompletedValue,
      scheme: schemeCtrl.text.isNotEmpty ? schemeCtrl.text : null,
      box: boxCtrl.text.isNotEmpty ? boxCtrl.text : null,
      front: frontCtrl.text.isNotEmpty ? frontCtrl.text : null,
      stunt: stuntCtrl.text.isNotEmpty ? stuntCtrl.text : null,
      blitz: blitzCtrl.text.isNotEmpty ? blitzCtrl.text : null,
      coverage: coverageCtrl.text.isNotEmpty ? coverageCtrl.text : null,
      specialDefense: specialDefenseCtrl.text.isNotEmpty ? specialDefenseCtrl.text : null,
    );

    print('New play data created: ${newData.toJson()}');

    // Insert into supabase
    try {
      print('Attempting to insert into Supabase...');
      final inserted = await _filmDataService.createGameData(newData);
      print('Successfully inserted play with ID: ${inserted.id}');
      plays.add(inserted);
      notifyListeners();

      // Optionally auto-increment the play # for next time
      int next = playNumber + 1;
      playNumberCtrl.text = next.toString();

      // Clear other fields
      clearFields();
    } catch (e) {
      print('Error saving play: $e');
      print('Error details: ${e.toString()}');
    }
  }

  void clearFields() {
    driveNumberCtrl.clear();
    quarterCtrl.clear();
    yardlineNumber = 0;
    hashCtrl.clear();
    downCtrl.clear();
    distanceCtrl.clear();
    flagValue = false;

    personnelCtrl.clear();
    formationCtrl.clear();
    adjustmentCtrl.clear();
    shiftCtrl.clear();
    motionCtrl.clear();
    runCtrl.clear();
    protectionCtrl.clear();
    passCtrl.clear();
    specialOffenseCtrl.clear();
    passCompletedValue = false;

    schemeCtrl.clear();
    boxCtrl.clear();
    frontCtrl.clear();
    stuntCtrl.clear();
    blitzCtrl.clear();
    coverageCtrl.clear();
    specialDefenseCtrl.clear();

    notifyListeners();
  }

  GameData? currentlyEditingPlay;

  void editPlay(GameData play) {
    currentlyEditingPlay = play;
    
    // Fill in all the form fields with the play's data
    playNumberCtrl.text = play.playNumber?.toString() ?? '';
    driveNumberCtrl.text = play.drive?.toString() ?? '';
    quarterCtrl.text = play.quarter?.toString() ?? '';
    
    // Parse yardline string to set plus/minus and number
    if (play.yardline != null) {
      if (play.yardline!.startsWith('+')) {
        yardlinePlus = true;
        yardlineNumber = int.tryParse(play.yardline!.substring(1)) ?? 0;
      } else if (play.yardline!.startsWith('-')) {
        yardlinePlus = false;
        yardlineNumber = int.tryParse(play.yardline!.substring(1)) ?? 0;
      }
    }
    
    hashCtrl.text = play.hash ?? '';
    downCtrl.text = play.down?.toString() ?? '';
    distanceCtrl.text = play.distance?.toString() ?? '';
    flagValue = play.flag ?? false;

    personnelCtrl.text = play.personnel ?? '';
    formationCtrl.text = play.formation ?? '';
    adjustmentCtrl.text = play.adjustment ?? '';
    shiftCtrl.text = play.shift ?? '';
    motionCtrl.text = play.motion ?? '';
    runCtrl.text = play.run ?? '';
    protectionCtrl.text = play.protection ?? '';
    passCtrl.text = play.pass ?? '';
    specialOffenseCtrl.text = play.specialOffense ?? '';
    passCompletedValue = play.passCompleted ?? false;

    schemeCtrl.text = play.scheme ?? '';
    boxCtrl.text = play.box ?? '';
    frontCtrl.text = play.front ?? '';
    stuntCtrl.text = play.stunt ?? '';
    blitzCtrl.text = play.blitz ?? '';
    coverageCtrl.text = play.coverage ?? '';
    specialDefenseCtrl.text = play.specialDefense ?? '';

    notifyListeners();
  }

  Future<void> updateCurrentPlay() async {
    if (currentlyEditingPlay == null || teamId == null) return;

    final updatedData = GameData(
      id: currentlyEditingPlay!.id,
      teamId: teamId!,
      playNumber: int.tryParse(playNumberCtrl.text),
      drive: int.tryParse(driveNumberCtrl.text),
      quarter: int.tryParse(quarterCtrl.text),
      yardline: yardlinePlus
          ? '+${yardlineNumber.toString()}'
          : '-${yardlineNumber.toString()}',
      hash: hashCtrl.text,
      down: int.tryParse(downCtrl.text),
      distance: int.tryParse(distanceCtrl.text),
      flag: flagValue,
      personnel: personnelCtrl.text,
      formation: formationCtrl.text,
      adjustment: adjustmentCtrl.text,
      shift: shiftCtrl.text,
      motion: motionCtrl.text,
      run: runCtrl.text,
      protection: protectionCtrl.text,
      pass: passCtrl.text,
      specialOffense: specialOffenseCtrl.text,
      passCompleted: passCompletedValue,
      scheme: schemeCtrl.text,
      box: boxCtrl.text,
      front: frontCtrl.text,
      stunt: stuntCtrl.text,
      blitz: blitzCtrl.text,
      coverage: coverageCtrl.text,
      specialDefense: specialDefenseCtrl.text,
    );

    try {
      final updated = await _filmDataService.updateGameData(updatedData);
      final index = plays.indexWhere((p) => p.id == updated.id);
      if (index != -1) {
        plays[index] = updated;
      }
      currentlyEditingPlay = null;
      clearFields();
      notifyListeners();
    } catch (e) {
      print('Error updating play: $e');
    }
  }

  Future<void> deletePlay(String playId) async {
    try {
      await _filmDataService.deleteGameData(playId);
      plays.removeWhere((play) => play.id == playId);
      notifyListeners();
    } catch (e) {
      print('Error deleting play: $e');
    }
  }

  @override
  void dispose() {
    playNumberCtrl.dispose();
    driveNumberCtrl.dispose();
    quarterCtrl.dispose();
    yardlineCtrl.dispose();
    hashCtrl.dispose();
    downCtrl.dispose();
    distanceCtrl.dispose();
    distanceCustomCtrl.dispose();

    personnelCtrl.dispose();
    formationCtrl.dispose();
    adjustmentCtrl.dispose();
    shiftCtrl.dispose();
    motionCtrl.dispose();
    runCtrl.dispose();
    protectionCtrl.dispose();
    passCtrl.dispose();
    specialOffenseCtrl.dispose();

    schemeCtrl.dispose();
    boxCtrl.dispose();
    frontCtrl.dispose();
    stuntCtrl.dispose();
    blitzCtrl.dispose();
    coverageCtrl.dispose();
    specialDefenseCtrl.dispose();

    super.dispose();
  }
}
