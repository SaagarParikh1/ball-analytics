// options_data.dart (FOLDER LOCATION)
// Options Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/Services/options_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. VIEW MODEL FOR OPTIONS DATA OPERATIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Handles business logic for options data operations
class OptionsViewModel {
  /// Service for options data operations
  final OptionsService _optionsService = OptionsService();

  /// Retrieves all offensive options for a team
  /// 
  /// [teamId] The team ID to fetch options for
  /// Returns a map of option types to their values
  Future<Map<String, List<String>>> getAllOptions(String teamId) async {
    final personnel = await _optionsService.getOptions(
        table: 'personnel', column: 'personnel', teamId: teamId);
    final formation = await _optionsService.getOptions(
        table: 'formation', column: 'formation', teamId: teamId);
    final adjustment = await _optionsService.getOptions(
        table: 'adjustment', column: 'adjustment', teamId: teamId);
    final shift = await _optionsService.getOptions(
        table: 'shift', column: 'shift', teamId: teamId);
    final motion = await _optionsService.getOptions(
        table: 'motion', column: 'motion', teamId: teamId);
    final run = await _optionsService.getOptions(
        table: 'run', column: 'run', teamId: teamId);
    final protection = await _optionsService.getOptions(
        table: 'protection', column: 'protection', teamId: teamId);
    final pass = await _optionsService.getOptions(
        table: 'pass', column: 'pass', teamId: teamId);
    final special = await _optionsService.getOptions(
        table: 'special_offense', column: 'special', teamId: teamId);

    return {
      'personnel': personnel,
      'formation': formation,
      'adjustment': adjustment,
      'shift': shift,
      'motion': motion,
      'run': run,
      'protection': protection,
      'pass': pass,
      'special': special,
    };
  }
  
  /// Retrieves all defensive options for a team
  /// 
  /// [teamId] The team ID to fetch options for
  /// Returns a map of option types to their values
  Future<Map<String, List<String>>> getDefensiveOptions(String teamId) async {
    final scheme = await _optionsService.getOptions(
        table: 'scheme', column: 'scheme', teamId: teamId);
    final box = await _optionsService.getOptions(
        table: 'box', column: 'box', teamId: teamId);
    final front = await _optionsService.getOptions(
        table: 'front', column: 'front', teamId: teamId);
    final stunt = await _optionsService.getOptions(
        table: 'stunt', column: 'stunt', teamId: teamId);
    final blitz = await _optionsService.getOptions(
        table: 'blitz', column: 'blitz', teamId: teamId);
    final coverage = await _optionsService.getOptions(
        table: 'coverage', column: 'coverage', teamId: teamId);
    final special = await _optionsService.getOptions(
        table: 'special_defense', column: 'special', teamId: teamId);

    return {
      'scheme': scheme,
      'box': box,
      'front': front,
      'stunt': stunt,
      'blitz': blitz,
      'coverage': coverage,
      'special': special,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Options Data Models: END
