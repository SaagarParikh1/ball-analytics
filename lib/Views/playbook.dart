/*
// playbook.dart (FOLDER LOCATION)
// Playbook Views: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES, CONTROLLERS, WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// 1.2 IMPORT CONTROLLERS
import '/Controllers/offensive_controller.dart';
// 1.3 IMPORT WIDGETS
import '/Widgets/appnavbar.dart';
import '/Widgets/createplay.dart';
import '/Widgets/addcomponents.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

class PlaybookPage extends StatelessWidget {
  const PlaybookPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Wrap with ChangeNotifierProvider for OffensiveController.
    return ChangeNotifierProvider<OffensiveController>(
      create: (_) => OffensiveController()
        ..fetchAllOffensivePlays(), // Assumes that fetchAllOffensivePlays() updates controller.plays.
      child: Scaffold(
        body: Consumer<OffensiveController>(
          builder: (context, controller, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const AppNavbar(),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Header row with page title and a toggle button.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Playbook - Offensive',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            IconButton(
                              icon: const Icon(Icons.swap_horiz),
                              onPressed: () {
                                // Toggle logic for switching views.
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Defensive view not implemented yet'),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Row with buttons to open dialogs.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () async {
                                // Open Create Play dialog.
                                bool? result = await showDialog(
                                  context: context,
                                  builder: (ctx) => CreatePlayDialog(offensiveController: controller),
                                );
                                // Refresh plays if a new play was created.
                                if (result == true) {
                                  controller.fetchAllOffensivePlays();
                                }
                              },
                              child: const Text('Create Play'),
                            ),
                            const SizedBox(width: 20),
                            ElevatedButton(
                              onPressed: () async {
                                // Open Add Components dialog.
                                await showDialog(
                                  context: context,
                                  builder: (ctx) => const AddComponentsDialog(),
                                );
                              },
                              child: const Text('Add Components'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // DataTable for displaying offensive plays.
                        _buildPlaysTable(controller),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Helper method to build a DataTable for plays.
  Widget _buildPlaysTable(OffensiveController controller) {
    if (controller.plays.isEmpty) {
      return const Center(child: Text('No plays available'));
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Personnel')),
          DataColumn(label: Text('Formation')),
          DataColumn(label: Text('Adjustment')),
          DataColumn(label: Text('Shift')),
          DataColumn(label: Text('Motion')),
          DataColumn(label: Text('Run')),
          DataColumn(label: Text('Protection')),
          DataColumn(label: Text('Pass')),
          DataColumn(label: Text('Special')),
        ],
        rows: controller.plays.map((play) {
          return DataRow(cells: [
            DataCell(Text(play.personnel ?? '')),
            DataCell(Text(play.formation ?? '')),
            DataCell(Text(play.adjustment ?? '')),
            DataCell(Text(play.shift ?? '')),
            DataCell(Text(play.motion ?? '')),
            DataCell(Text(play.run ?? '')),
            DataCell(Text(play.protection ?? '')),
            DataCell(Text(play.pass ?? '')),
            DataCell(Text(play.special ?? '')),
          ]);
        }).toList(),
      ),
    );
  }
}
/// ---------------------------------------------------------------------------------------------
// Playbook Views: END
*/
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/Controllers/offensive_controller.dart';

class PlaybookPage extends StatefulWidget {
  @override
  _PlaybookPage createState() => _PlaybookPage();
}

class _PlaybookPage extends State<PlaybookPage> {
  late OffensiveController offensiveController;

  @override
  void initState() {
    super.initState();
    // Initialize the offensive controller
    offensiveController = OffensiveController();
    offensiveController.fetchOffensiveData();
  }

  @override
  void dispose() {
    offensiveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => offensiveController,
      child: Scaffold(
        appBar: AppBar(title: Text('Offensive Playbook')),
        body: Consumer<OffensiveController>(
          builder: (context, controller, child) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: controller.personnelController,
                      decoration: InputDecoration(labelText: 'Personnel'),
                    ),
                    TextFormField(
                      controller: controller.formationController,
                      decoration: InputDecoration(labelText: 'Formation'),
                    ),
                    TextFormField(
                      controller: controller.adjustmentController,
                      decoration: InputDecoration(labelText: 'Adjustment'),
                    ),
                    TextFormField(
                      controller: controller.shiftController,
                      decoration: InputDecoration(labelText: 'Shift'),
                    ),
                    TextFormField(
                      controller: controller.motionController,
                      decoration: InputDecoration(labelText: 'Motion'),
                    ),
                    TextFormField(
                      controller: controller.runController,
                      decoration: InputDecoration(labelText: 'Run'),
                    ),
                    TextFormField(
                      controller: controller.protectionController,
                      decoration: InputDecoration(labelText: 'Protection'),
                    ),
                    TextFormField(
                      controller: controller.passController,
                      decoration: InputDecoration(labelText: 'Pass'),
                    ),
                    TextFormField(
                      controller: controller.specialController,
                      decoration: InputDecoration(labelText: 'Special'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        await controller.createOrUpdateOffensivePlay();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Play Updated Successfully!')),
                        );
                      },
                      child: Text('Save Play'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

