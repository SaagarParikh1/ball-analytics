import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/Controllers/film_controller.dart';
import '/Widgets/navigation/appnavbar.dart';
import '/Widgets/film/game_data_section.dart';
import '/Widgets/film/offensive_data_section.dart';
import '/Widgets/film/defensive_data_section.dart';
import '/Widgets/film/saved_plays_table.dart';
import '/Models/game_data.dart'; // For referencing the model if needed

class FilmPage extends StatelessWidget {
  const FilmPage({Key? key}) : super(key: key);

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
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left: Game Data
                        Expanded(
                          child: GameDataSection(controller: controller),
                        ),
                        const SizedBox(width: 16),

                        // Middle: Offensive Data
                        Expanded(
                          child: OffensiveDataSection(controller: controller),
                        ),
                        const SizedBox(width: 16),

                        // Right: Defensive Data
                        Expanded(
                          child: DefensiveDataSection(controller: controller),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => controller.savePlay(),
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
                    child: const Text('Save Play'),
                  ),
                  const SizedBox(height: 20),
                  // The bottom listing of all plays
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