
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
class PlaybookPage extends StatefulWidget {
  @override
  _PlaybookPage createState() => _PlaybookPage();
}

class _PlaybookPage extends State<PlaybookPage> {
  late OffensiveController offensiveController;

  @override
  void initState() {
    super.initState();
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
    return ChangeNotifierProvider<OffensiveController>(
      create: (_) => OffensiveController()..fetchOffensiveData(),

      child: Scaffold(
        body: Column(
          children: [
            const AppNavbar(),
            Expanded(
              child: Consumer<OffensiveController>(
                builder: (context, controller, child) {
                  return Padding(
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
                                  ],
                                );
                              }).toList()
                            : [],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Buttons below the table
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      //showDialog(
                        //context: context,
                        //builder: (context) => AddPlayDialog(),
                      //);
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
      ),
    );
  }
}

/// ---------------------------------------------------------------------------------------------
// Playbook Views: END