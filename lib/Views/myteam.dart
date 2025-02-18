// myteam.dart (Views Folder)
// My Team View: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT NECESSARY PACKAGES, FILES, OR WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import 'package:flutter/material.dart';
import '/Models/team_data.dart';
import '/Models/opponent_data.dart';
import '/Models/schedule_data.dart';
import '/Widgets/appnavbar.dart'; // Custom Navigation Bar
import '/Services/opponent_services.dart';
import '/Services/schedule_services.dart';
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. INITIALIZE THE PAGE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
class MyTeamPage extends StatefulWidget {
  const MyTeamPage({Key? key}) : super(key: key);

  @override
  _MyTeamPageState createState() => _MyTeamPageState();
}
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++



class _MyTeamPageState extends State<MyTeamPage> {
  final _formKey = GlobalKey<FormState>();

  // Team controllers
  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _teamLocationController = TextEditingController();
  final TextEditingController _teamYearController = TextEditingController();
  final TextEditingController _teamLogoController = TextEditingController();

  // We might store a single TeamData or multiple. 
  // If you only have 1 team row, you can store it in a single TeamData? 
  TeamData? _myTeam;

  // Opponent and Schedule Lists
  List<OpponentData> _opponents = [];
  List<ScheduleData> _schedule = [];

  // Services / ViewModels
  final MyTeamViewModel _teamViewModel = MyTeamViewModel();
  final OpponentService _opponentService = OpponentService();
  final ScheduleService _scheduleService = ScheduleService();

  @override
  void initState() {
    super.initState();
    _fetchTeamData();
    _fetchOpponents();
    _fetchSchedule();
  }

  Future<void> _fetchTeamData() async {
    try {
      // If you only have one "team" row for each user, you might just fetch the first row:
      final teams = await _teamViewModel.getTeams();
      if (teams.isNotEmpty) {
        // For simplicity, assume the first row is "myTeam"
        setState(() {
          _myTeam = teams.first;
          _teamNameController.text = _myTeam?.name ?? '';
          _teamLocationController.text = _myTeam?.location ?? '';
          _teamYearController.text = _myTeam?.year ?? '';
          _teamLogoController.text = _myTeam?.logo ?? '';
        });
      }
    } catch (e) {
      print('Error fetching team data: $e');
    }
  }

  Future<void> _fetchOpponents() async {
    try {
      final opponents = await _opponentService.getOpponentData();
      setState(() {
        _opponents = opponents;
      });
    } catch (e) {
      print('Error fetching opponents: $e');
    }
  }

  Future<void> _fetchSchedule() async {
    try {
      final schedules = await _scheduleService.getAllSchedules();
      setState(() {
        _schedule = schedules;
      });
    } catch (e) {
      print('Error fetching schedule: $e');
    }
  }

  Future<void> _createOrUpdateTeam() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _teamNameController.text.trim();
    final location = _teamLocationController.text.trim();
    final year = _teamYearController.text.trim();
    final logo = _teamLogoController.text.trim();

    try {
      if (_myTeam == null) {
        // Create new team
        final newTeam = await _teamViewModel.createTeam(
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        setState(() {
          _myTeam = newTeam;
        });
      } else {
        // Update existing team
        final updated = TeamData(
          id: _myTeam!.id,
          createdAt: _myTeam!.createdAt,
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        final result = await _teamViewModel.updateTeam(updated);
        setState(() {
          _myTeam = result;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Team saved successfully!')),
      );
    } catch (e) {
      print('Error creating/updating team: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // -------------------------------
  // Opponent creation dialog
  // -------------------------------
  void _showAddOpponentDialog() {
    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController yearCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Create a new Opponent'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Opponent Name'),
                ),
                TextField(
                  controller: yearCtrl,
                  decoration: const InputDecoration(labelText: 'Year'),
                ),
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
                final opponent = OpponentData(
                  name: nameCtrl.text.trim(),
                  year: yearCtrl.text.trim(),
                );
                try {
                  await _opponentService.createOpponent(opponent);
                  Navigator.of(ctx).pop();
                  _fetchOpponents(); // refresh the list
                } catch (e) {
                  print('Error creating opponent: $e');
                  Navigator.of(ctx).pop();
                }
              },
              child: const Text('Create'),
            ),
          ],
        );
      },
    );
  }

  // -------------------------------
  // Schedule creation dialog
  // -------------------------------
  void _showAddScheduleDialog() {
    final TextEditingController opponentCtrl = TextEditingController();
    final TextEditingController dateCtrl = TextEditingController();
    final TextEditingController locationCtrl = TextEditingController();
    bool homeAway = true; // default to home
    final TextEditingController resultCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (BuildContext ctx, setStateDialog) {
            return AlertDialog(
              title: const Text('Add Game to Schedule'),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(
                      controller: opponentCtrl,
                      decoration: const InputDecoration(labelText: 'Opponent Name'),
                    ),
                    TextField(
                      controller: dateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Date (YYYY-MM-DD HH:mm)',
                      ),
                    ),
                    TextField(
                      controller: locationCtrl,
                      decoration: const InputDecoration(labelText: 'Location'),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Home or Away'),
                        Switch(
                          value: homeAway,
                          onChanged: (val) {
                            setStateDialog(() {
                              homeAway = val;
                            });
                          },
                        ),
                        Text(homeAway ? 'Home' : 'Away'),
                      ],
                    ),
                    TextField(
                      controller: resultCtrl,
                      decoration: const InputDecoration(labelText: 'Result'),
                    ),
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
                    try {
                      DateTime? parsedDate;
                      if (dateCtrl.text.isNotEmpty) {
                        parsedDate = DateTime.tryParse(dateCtrl.text.trim());
                      }

                      final scheduleData = ScheduleData(
                        opponent: opponentCtrl.text.trim(),
                        date: parsedDate,
                        location: locationCtrl.text.trim(),
                        homeOrAway: homeAway,
                        result: resultCtrl.text.trim(),
                      );

                      await _scheduleService.createSchedule(scheduleData);
                      Navigator.of(ctx).pop();
                      _fetchSchedule();
                    } catch (e) {
                      print('Error creating schedule: $e');
                      Navigator.of(ctx).pop();
                    }
                  },
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // -------------------------------
  // Build the actual page
  // -------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Custom Navbar
            const AppNavbar(),

            // 2. Team Info Form
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      'My Team',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 20),

                    // Team Name
                    Row(
                      children: [
                        const Text('Team Name: '),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _teamNameController,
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
                            controller: _teamLocationController,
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
                            controller: _teamYearController,
                            decoration: const InputDecoration(
                              hintText: '2023, 2024, etc.',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Logo
                    Row(
                      children: [
                        const Text('Logo URL: '),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _teamLogoController,
                            decoration: const InputDecoration(
                              hintText: 'Enter logo URL or path',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Create/Update button
                    ElevatedButton(
                      onPressed: _createOrUpdateTeam,
                      child: Text(_myTeam == null ? 'Create Team' : 'Update Team'),
                    ),
                  ],
                ),
              ),
            ),

            // 3. Row for Opponents and Schedule side by side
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
                        Text('Opponents',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 10),
                        _buildOpponentTable(),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: _showAddOpponentDialog,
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
                        Text('Schedule',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 10),
                        _buildScheduleTable(),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: _showAddScheduleDialog,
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
      ),
    );
  }

  // Helper widgets for Opponents table
  Widget _buildOpponentTable() {
    if (_opponents.isEmpty) {
      return const Text('No opponents found.');
    }
    // Example using DataTable
    return DataTable(
      columns: const [
        DataColumn(label: Text('Name')),
        DataColumn(label: Text('Year')),
      ],
      rows: _opponents.map((opp) {
        return DataRow(
          cells: [
            DataCell(Text(opp.name)),
            DataCell(Text(opp.year ?? '')),
          ],
        );
      }).toList(),
    );
  }

  // Helper widget for Schedule table
  Widget _buildScheduleTable() {
    if (_schedule.isEmpty) {
      return const Text('No schedule data found.');
    }
    // Example using DataTable
    return DataTable(
      columns: const [
        DataColumn(label: Text('Opponent')),
        DataColumn(label: Text('Date')),
        DataColumn(label: Text('Location')),
        DataColumn(label: Text('Home/Away')),
        DataColumn(label: Text('Result')),
      ],
      rows: _schedule.map((sch) {
        return DataRow(
          cells: [
            DataCell(Text(sch.opponent)),
            DataCell(Text(sch.date?.toString() ?? '')),
            DataCell(Text(sch.location ?? '')),
            DataCell(Text(sch.homeOrAway == true ? 'Home' : 'Away')),
            DataCell(Text(sch.result ?? '')),
          ],
        );
      }).toList(),
    );
  }
}
