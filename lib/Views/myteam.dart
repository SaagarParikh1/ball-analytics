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
// ---------------------------------------------------------------------------------------------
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
      create: (_) => MyTeamController()..fetchTeamData(),
      child: Scaffold(
        body: Consumer<MyTeamController>(
          builder: (context, controller, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const AppNavbar(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Team Logo", style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                              Text("Team Name", style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                              Text("Location", style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                              Text("Year", style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.0),
                            boxShadow: [
                              BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (controller.myTeam?.logo != null)
                                Image.network(controller.myTeam?.logo ?? '', width: 60, height: 60, fit: BoxFit.cover)
                              else
                                const Icon(Icons.error, size: 60),
                              Text(
                                controller.myTeam?.name ?? 'N/A',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.myTeam?.location ?? 'N/A',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                controller.myTeam?.year ?? 'N/A',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Opponents Box
                        Expanded(
                          flex: 1, // Smaller flex value for the opponents box
                          child: Container(
                            padding: const EdgeInsets.all(15.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Opponents', style: Theme.of(context).textTheme.titleLarge),
                                const SizedBox(height: 10),
                                _buildOpponentTable(controller),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (ctx) {
                                        return AddOpponentDialog(
                                          opponentService: controller.opponentViewModel.opponentService,
                                          onOpponentAdded: () => controller.fetchOpponents(),
                                        );
                                      },
                                    );
                                  },
                                  child: const Text('Create a new Opponent'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20), // Space between the two boxes
                        // Schedule Box
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.all(15.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Schedule', style: Theme.of(context).textTheme.titleLarge),
                                const SizedBox(height: 10),
                                _buildScheduleTable(controller),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (ctx) {
                                        return AddScheduleDialog(
                                          scheduleService: controller.scheduleViewModel.scheduleService,
                                          onScheduleAdded: controller.fetchSchedules,
                                        );
                                      },
                                    );
                                  },
                                  child: const Text('Add a Game to Schedule'),
                                ),
                              ],
                            ),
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

  Widget _buildOpponentTable(MyTeamController controller) {
    if (controller.opponents.isEmpty) {
      return const Text('No opponents found.');
    }
    return DataTable(
      columns: const [
        DataColumn(label: Text('Opponent')),
        DataColumn(label: Text('Year')),
      ],
      rows: controller.opponents.map((opp) {
    return DataRow(cells: [
      DataCell(
        Row(
          children: [
            Image.network(
              opp.logo ?? '',
              width:60,
              height: 60,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 8), // Adjust this for desired spacing
            Text(opp.name),
          ],
        )
      ),
      DataCell(Text(opp.year ?? '')),
    ]);
      }).toList(),
    );
  }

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
          DataCell(
            Container(
              width: 300, // Adjust this width as needed
              child: Row(
                children: [
                  Image.network(
                    sch.logo ?? '',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 8), // Spacing between logo and text
                  Expanded(
                    child: Text(
                      sch.opponent,
                      overflow: TextOverflow.ellipsis, // Optional: handle long text gracefully
                    ),
                  ),
                ],
              ),
            ),
          ),
          DataCell(Text(sch.date?.toString() ?? '')),
          DataCell(Text(sch.location ?? '')),
          DataCell(Text(sch.homeOrAway == true ? 'Home' : 'Away')),
          DataCell(Text(sch.result ?? '')),
        ]);
      }).toList(),
    );
  }
}
