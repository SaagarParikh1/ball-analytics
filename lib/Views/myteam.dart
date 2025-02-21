// myteam.dart (Views)
// My Team Views: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES, CONTROLLERS, WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// 1.2 IMPORT CONTROLLERS
import '/Controllers/team_controller.dart';
// 1.3 IMPORT WIDGETS
import '/Widgets/appnavbar.dart';
import '/Widgets/add_opponent_dialog.dart';
import '/Widgets/add_schedule_dialog.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. BUILD OUT THE USER INTERFACE REFERENCING IMPORTED WIDGETS AND DATA IN MODELS =-=-=-=-=-=-=-
class MyTeamPage extends StatelessWidget {
  const MyTeamPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Wrap with ChangeNotifierProvider
    return ChangeNotifierProvider<MyTeamController>(
      create: (_) => MyTeamController()
        ..fetchTeamData(),
        //..fetchOpponents()
        //..fetchSchedules(),
      child: Scaffold(
        body: Consumer<MyTeamController>(
          builder: (context, controller, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const AppNavbar(),
                  // Team Info Form
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            'My Team',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 20),
                          // Display Team Logo if available
                          if (controller.teamLogoController.text.isNotEmpty)
                            Column(
                              children: [
                                Center(
                                  child: Image.network(
                                    controller.teamLogoController.text,
                                    height: 150, // adjust size as needed
                                    width: 150,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(Icons.error,
                                          size: 50, color: Colors.red);
                                    },
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          // Team Name
                          Row(
                            children: [
                              const Text('Team Name: '),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: controller.teamNameController,
                                  decoration: const InputDecoration(
                                    hintText: 'Enter Team Name',
                                    border: OutlineInputBorder(),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter a team name';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          // Location
                          Row(
                            children: [
                              const Text('Location: '),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: controller.teamLocationController,
                                  decoration: const InputDecoration(
                                    hintText: 'Enter Location',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          // Year
                          Row(
                            children: [
                              const Text('Year: '),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: controller.teamYearController,
                                  decoration: const InputDecoration(
                                    hintText: '2023, 2024, etc.',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          // Logo URL input
                          Row(
                            children: [
                              const Text('Logo URL: '),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: controller.teamLogoController,
                                  decoration: const InputDecoration(
                                    hintText: 'Enter logo URL or path',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () async {
                              await controller.createOrUpdateTeam();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Team saved successfully!'),
                                ),
                              );
                            },
                            child: Text(controller.myTeam == null
                                ? 'Create Team'
                                : 'Update Team'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Opponents and Schedule sections
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Opponents
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Opponents',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 10),
                              _buildOpponentTable(controller),
                              const SizedBox(height: 10),
                              ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) {
                                      return AddOpponentDialog(
                                        opponentService: controller
                                            .opponentViewModel.opponentService,
                                        onOpponentAdded:
                                            () => controller.fetchOpponents(),
                                      );
                                    },
                                  );
                                },
                                child: const Text('Create a new Opponent'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Schedule
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Schedule',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 10),
                              _buildScheduleTable(controller),
                              const SizedBox(height: 10),
                              ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) {
                                      return AddScheduleDialog(
                                        scheduleService: controller
                                            .scheduleViewModel.scheduleService,
                                        onScheduleAdded:
                                            controller.fetchSchedules,
                                      );
                                    },
                                  );
                                },
                                child: const Text('Add a Game to Schedule'),
                              ),
                            ],
                          ),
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

  // Helper method to build opponents table
  Widget _buildOpponentTable(MyTeamController controller) {
    if (controller.opponents.isEmpty) {
      return const Text('No opponents found.');
    }
    return DataTable(
      columns: const [
        DataColumn(label: Text('Name')),
        DataColumn(label: Text('Year')),
      ],
      rows: controller.opponents.map((opp) {
        return DataRow(cells: [
          DataCell(Text(opp.name)),
          DataCell(Text(opp.year ?? '')),
        ]);
      }).toList(),
    );
  }

  // Helper method to build schedule table
  Widget _buildScheduleTable(MyTeamController controller) {
    if (controller.schedules.isEmpty) {
      return const Text('No schedule data found.');
    }
    return DataTable(
      columns: const [
        DataColumn(label: Text('Opponent')),
        DataColumn(label: Text('Date')),
        DataColumn(label: Text('Location')),
        DataColumn(label: Text('Home/Away')),
        DataColumn(label: Text('Result')),
      ],
      rows: controller.schedules.map((sch) {
        return DataRow(cells: [
          DataCell(Text(sch.opponent)),
          DataCell(Text(sch.date?.toString() ?? '')),
          DataCell(Text(sch.location ?? '')),
          DataCell(Text(sch.homeOrAway == true ? 'Home' : 'Away')),
          DataCell(Text(sch.result ?? '')),
        ]);
      }).toList(),
    );
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// My Team View: END