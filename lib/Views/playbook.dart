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
import '/Models/offensive_data.dart'; 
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
                                              if (play != null) {
                                                _showEditDialog(context, play!, controller);
                                              }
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

void _showEditDialog(BuildContext context, OffensiveData play, OffensiveController controller) {
  // Initialize controllers with current play data
  final TextEditingController personnelController = TextEditingController(text: play.personnel);
  final TextEditingController formationController = TextEditingController(text: play.formation);
  final TextEditingController adjustmentController = TextEditingController(text: play.adjustment);
  final TextEditingController shiftController = TextEditingController(text: play.shift);
  final TextEditingController motionController = TextEditingController(text: play.motion);
  final TextEditingController runController = TextEditingController(text: play.run);
  final TextEditingController protectionController = TextEditingController(text: play.protection);
  final TextEditingController passController = TextEditingController(text: play.pass);
  final TextEditingController specialController = TextEditingController(text: play.special);

  showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text('Edit Play'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTextField(personnelController, "Personnel"),
              _buildTextField(formationController, "Formation"),
              _buildTextField(adjustmentController, "Adjustment"),
              _buildTextField(shiftController, "Shift"),
              _buildTextField(motionController, "Motion"),
              _buildTextField(runController, "Run"),
              _buildTextField(protectionController, "Protection"),
              _buildTextField(passController, "Pass"),
              _buildTextField(specialController, "Special"),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              // ✅ Create a new updated play object
              final updatedPlay = OffensiveData(
                id: play.id, // Keep original ID
                personnel: personnelController.text.trim(),
                formation: formationController.text.trim(),
                adjustment: adjustmentController.text.trim(),
                shift: shiftController.text.trim(),
                motion: motionController.text.trim(),
                run: runController.text.trim(),
                protection: protectionController.text.trim(),
                pass: passController.text.trim(),
                special: specialController.text.trim(),
                team_id: play.team_id, // Keep original team ID
              );

              await controller.offensiveViewModel.updateOffensivePlay(updatedPlay); // ✅ Update in Supabase
              await controller.fetchOffensiveData(); // ✅ Refresh table
              Navigator.of(ctx).pop(); // ✅ Close dialog
            },
            child: const Text("Save Changes"),
          ),
        ],
      );
    },
  );
}

// Helper for text field styling
Widget _buildTextField(TextEditingController controller, String label) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    ),
  );
}

}