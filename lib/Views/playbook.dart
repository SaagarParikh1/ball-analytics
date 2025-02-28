// playbook.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/Controllers/offensive_controller.dart';
import '/Controllers/defensive_controller.dart';  // Add this import for defensive data
import '/Widgets/appnavbar.dart';
import '/Widgets/add_a_play.dart';
import '/Widgets/add_a_component.dart';

class PlaybookPage extends StatefulWidget {
  const PlaybookPage({Key? key}) : super(key: key);

  @override
  _PlaybookPageState createState() => _PlaybookPageState();
}

class _PlaybookPageState extends State<PlaybookPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Playbook'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Offensive'),
              Tab(text: 'Defensive'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            // Offensive Tab
            ChangeNotifierProvider<OffensiveController>(
              create: (_) => OffensiveController()..fetchOffensiveData(),
              child: Consumer<OffensiveController>(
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
                                                              onPressed: () async {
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
            // Defensive Tab
            ChangeNotifierProvider<DefensiveController>(
              create: (_) => DefensiveController()..fetchDefensiveData(),
              child: Consumer<DefensiveController>(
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
                                DataColumn(label: Text('Scheme')),
                                DataColumn(label: Text('Box')),
                                DataColumn(label: Text('Front')),
                                DataColumn(label: Text('Stunt')),
                                DataColumn(label: Text('Blitz')),
                                DataColumn(label: Text('Coverage')),
                                DataColumn(label: Text('Special')),
                                DataColumn(label: Text('Actions')),
                              ],
                              rows: controller.defense.isNotEmpty
                                  ? controller.defense.map((play) {
                                      return DataRow(
                                        cells: [
                                          DataCell(Text(play?.scheme ?? '')),
                                          DataCell(Text(play?.box ?? '')),
                                          DataCell(Text(play?.front ?? '')),
                                          DataCell(Text(play?.stunt ?? '')),
                                          DataCell(Text(play?.blitz ?? '')),
                                          DataCell(Text(play?.coverage ?? '')),
                                          DataCell(Text(play?.special ?? '')),
                                          DataCell(
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                                  onPressed: () {
                                                    _showEditDefensiveDialog(context, play);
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
                                                              onPressed: () async {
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
                                    controller.fetchDefensiveData();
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
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, dynamic play) {
    // Editing logic for offensive play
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

  void _showEditDefensiveDialog(BuildContext context, dynamic play) {
    // Editing logic for defensive play
    TextEditingController schemeController = TextEditingController(text: play?.scheme ?? '');
    TextEditingController boxController = TextEditingController(text: play?.box ?? '');
    TextEditingController frontController = TextEditingController(text: play?.front ?? '');
    TextEditingController stuntController = TextEditingController(text: play?.stunt ?? '');
    TextEditingController blitzController = TextEditingController(text: play?.blitz ?? '');
    TextEditingController coverageController = TextEditingController(text: play?.coverage ?? '');
    TextEditingController specialController = TextEditingController(text: play?.special ?? '');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit Defensive Play'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(controller: schemeController, decoration: const InputDecoration(labelText: 'Scheme')),
                TextFormField(controller: boxController, decoration: const InputDecoration(labelText: 'Box')),
                TextFormField(controller: frontController, decoration: const InputDecoration(labelText: 'Front')),
                TextFormField(controller: stuntController, decoration: const InputDecoration(labelText: 'Stunt')),
                TextFormField(controller: blitzController, decoration: const InputDecoration(labelText: 'Blitz')),
                TextFormField(controller: coverageController, decoration: const InputDecoration(labelText: 'Coverage')),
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
                play.scheme = schemeController.text;
                play.box = boxController.text;
                play.front = frontController.text;
                play.stunt = stuntController.text;
                play.blitz = blitzController.text;
                play.coverage = coverageController.text;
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
