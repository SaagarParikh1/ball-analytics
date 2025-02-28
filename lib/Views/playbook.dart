// playbook.dart (FOLDER LOCATION)
// Playbook Views: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES, CONTROLLERS, WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// 1.2 IMPORT CONTROLLERS
import '/Controllers/offensive_controller.dart';
// 1.3 IMPORT WIDGETS
import '/Widgets/appnavbar.dart';
import '/Widgets/add_a_play.dart';
import '/Widgets/add_a_component.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. BUILD OUT THE USER INTERFACE REFERENCING IMPORTED WIDGETS AND DATA IN MODELS =-=-=-=-=-=-=-

class PlaybookPage extends StatelessWidget {
  const PlaybookPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OffensiveController>(
      create: (_) => OffensiveController()..fetchOffensiveData(),
      child: Scaffold(
        body: Consumer<OffensiveController>(
          builder: (context, controller, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const AppNavbar(),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: SingleChildScrollView(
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
                          DataColumn(label: Text('Actions')),
                        ],
                        rows: controller.offense.isNotEmpty
                            ? controller.offense.map((play) {
                                return DataRow(
                                  cells: [
                                    DataCell(Text(play?.personnel ?? '')),
                                    DataCell(Text(play?.formation ?? '')),
                                    DataCell(Text(play?.adjustment ?? '')),
                                    DataCell(Text(play?.shift ?? '')),
                                    DataCell(Text(play?.motion ?? '')),
                                    DataCell(Text(play?.run ?? '')),
                                    DataCell(Text(play?.protection ?? '')),
                                    DataCell(Text(play?.pass ?? '')),
                                    DataCell(Text(play?.special ?? '')),
                                    DataCell(
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.edit, color: Colors.blue),
                                            onPressed: () {
                                              _showEditDialog(context, play);
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete, color: Colors.red),
                                            onPressed: () {
                                              showDialog(
                                                context: context,
                                                builder: (ctx) {
                                                  return AlertDialog(
                                                    title: const Text('Delete Play'),
                                                    content: const Text('Are you sure you want to delete this play?'),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () => Navigator.of(ctx).pop(),
                                                        child: const Text('Cancel'),
                                                      ),
                                                      ElevatedButton(
                                                        onPressed: () async{
                                                          // Call your delete method here, e.g.:
                                                          // controller.deletePlay(play);
                                                          await controller.deletePlay(play!.id!); 
                                                          Navigator.of(ctx).pop();
                                                        },
                                                        child: const Text('Delete'),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }).toList()
                            : [],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (ctx) => AddPlayDialog(),
                            ).then((_) {
                            controller.fetchOffensiveData();
                          });
                          },
                          child: const Text('Add Play'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AddComponentDialog(),
                            );
                          },
                          child: const Text('Add Component'),
                        ),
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

  void _showEditDialog(BuildContext context, dynamic play) {
    TextEditingController personnelController = TextEditingController(text: play?.personnel ?? '');
    TextEditingController formationController = TextEditingController(text: play?.formation ?? '');
    TextEditingController adjustmentController = TextEditingController(text: play?.adjustment ?? '');
    TextEditingController shiftController = TextEditingController(text: play?.shift ?? '');
    TextEditingController motionController = TextEditingController(text: play?.motion ?? '');
    TextEditingController runController = TextEditingController(text: play?.run ?? '');
    TextEditingController protectionController = TextEditingController(text: play?.protection ?? '');
    TextEditingController passController = TextEditingController(text: play?.pass ?? '');
    TextEditingController specialController = TextEditingController(text: play?.special ?? '');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit Play'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(controller: personnelController, decoration: const InputDecoration(labelText: 'Personnel')),
                TextFormField(controller: formationController, decoration: const InputDecoration(labelText: 'Formation')),
                TextFormField(controller: adjustmentController, decoration: const InputDecoration(labelText: 'Adjustment')),
                TextFormField(controller: shiftController, decoration: const InputDecoration(labelText: 'Shift')),
                TextFormField(controller: motionController, decoration: const InputDecoration(labelText: 'Motion')),
                TextFormField(controller: runController, decoration: const InputDecoration(labelText: 'Run')),
                TextFormField(controller: protectionController, decoration: const InputDecoration(labelText: 'Protection')),
                TextFormField(controller: passController, decoration: const InputDecoration(labelText: 'Pass')),
                TextFormField(controller: specialController, decoration: const InputDecoration(labelText: 'Special')),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                play.personnel = personnelController.text;
                play.formation = formationController.text;
                play.adjustment = adjustmentController.text;
                play.shift = shiftController.text;
                play.motion = motionController.text;
                play.run = runController.text;
                play.protection = protectionController.text;
                play.pass = passController.text;
                play.special = specialController.text;

                Navigator.of(ctx).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}