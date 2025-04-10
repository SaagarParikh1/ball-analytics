// =============================================================================
// FILM VIEW
// Main interface for managing and analyzing football film data
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/Controllers/film_controller.dart';
import '/Widgets/navigation/appnavbar.dart';
import '/Widgets/film/game_data_section.dart';
import '/Widgets/film/offensive_data_section.dart';
import '/Widgets/film/defensive_data_section.dart';
import '/Widgets/film/saved_plays_table.dart';

/// The main film analysis page of the application.
/// 
/// This view provides a comprehensive interface for managing football film data,
/// including game information, offensive and defensive data sections, and a table
/// of saved plays. It uses a [FilmController] to manage the state and data operations.
class FilmPage extends StatelessWidget {
  const FilmPage({Key? key}) : super(key: key);

  /// Builds the action buttons for saving or updating plays.
  /// 
  /// Parameters:
  /// - [controller] The film controller managing the state
  /// 
  /// Returns a row of buttons for saving, updating, or canceling play edits.
  Widget _buildActionButtons(FilmController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () async {
            if (controller.currentlyEditingPlay != null) {
              await controller.updateCurrentPlay();
            } else {
              await controller.savePlay();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF15415F),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            controller.currentlyEditingPlay != null ? 'Update Play' : 'Save Play'
          ),
        ),
        if (controller.currentlyEditingPlay != null) ...[
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () {
              controller.currentlyEditingPlay = null;
              controller.clearFields();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 15,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Cancel Edit'),
          ),
        ],
      ],
    );
  }

  /// Builds the main data sections layout.
  /// 
  /// Parameters:
  /// - [controller] The film controller managing the state
  /// 
  /// Returns a row containing the game, offensive, and defensive data sections.
  Widget _buildDataSections(FilmController controller) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Game Data Section
          Expanded(
            child: GameDataSection(controller: controller),
          ),
          const SizedBox(width: 16),

          // Offensive Data Section
          Expanded(
            child: OffensiveDataSection(controller: controller),
          ),
          const SizedBox(width: 16),

          // Defensive Data Section
          Expanded(
            child: DefensiveDataSection(controller: controller),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<FilmController>(
      create: (_) => FilmController()..initController(),
      child: Scaffold(
        body: Consumer<FilmController>(
          builder: (context, controller, _) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const AppNavbar(),
                  
                  // Main Data Sections
                  _buildDataSections(controller),
                  
                  const SizedBox(height: 20),
                  
                  // Action Buttons
                  _buildActionButtons(controller),
                  
                  const SizedBox(height: 20),
                  
                  // Saved Plays Table
                  SavedPlaysTable(controller: controller),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}