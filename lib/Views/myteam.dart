// myteam.dart (Views Folder)

import 'package:flutter/material.dart';

import '/Models/team_data.dart';
import '/Models/opponent_data.dart';
import '/Models/schedule_data.dart';

// Import dialog widgets (if you’ve separated them out)
import '/Widgets/add_opponent_dialog.dart';
import '/Widgets/add_schedule_dialog.dart';
import '/Widgets/appnavbar.dart';

class MyTeamPage extends StatefulWidget {
  const MyTeamPage({Key? key}) : super(key: key);

  @override
  _MyTeamPageState createState() => _MyTeamPageState();
}

class _MyTeamPageState extends State<MyTeamPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for team info
  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _teamLocationController = TextEditingController();
  final TextEditingController _teamYearController = TextEditingController();
  final TextEditingController _teamLogoController = TextEditingController();

  // Local state variables
  TeamData? _myTeam;
  List<OpponentData> _opponents = [];
  List<ScheduleData> _schedules = [];

  // Create view model instances
  final MyTeamViewModel _teamViewModel = MyTeamViewModel();
  final OpponentViewModel _opponentViewModel = OpponentViewModel();
  final ScheduleViewModel _scheduleViewModel = ScheduleViewModel();

  @override
  void initState() {
    super.initState();
    _fetchTeamData();
    _fetchOpponents();
    _fetchSchedules();
  }

  Future<void> _fetchTeamData() async {
    try {
      final team = await _teamViewModel.getTeam();
      if (team != null) {
        setState(() {
          _myTeam = team;
          _teamNameController.text = team.name;
          _teamLocationController.text = team.location;
          _teamYearController.text = team.year ?? '';
          _teamLogoController.text = team.logo ?? '';
        });
      }
    } catch (e) {
      print('Error fetching team data: $e');
    }
  }

  Future<void> _fetchOpponents() async {
    try {
      final opponents = await _opponentViewModel.getOpponents();
      setState(() {
        _opponents = opponents;
      });
    } catch (e) {
      print('Error fetching opponents: $e');
    }
  }

  Future<void> _fetchSchedules() async {
    try {
      final schedules = await _scheduleViewModel.getSchedules();
      setState(() {
        _schedules = schedules;
      });
    } catch (e) {
      print('Error fetching schedules: $e');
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
        final updatedTeam = TeamData(
          id: _myTeam!.id,
          createdAt: _myTeam!.createdAt,
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        final result = await _teamViewModel.updateTeam(updatedTeam);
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

  // Dialog show methods
  void _showAddOpponentDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AddOpponentDialog(
          // If your dialog is built using the service directly, you can pass it from the view model:
          opponentService: _opponentViewModel.opponentService,
          onOpponentAdded: _fetchOpponents,
        );
      },
    );
  }

  void _showAddScheduleDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AddScheduleDialog(
          scheduleService: _scheduleViewModel.scheduleService,
          onScheduleAdded: _fetchSchedules,
        );
      },
    );
  }

  // Build UI (only UI code remains here)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppNavbar(),
            // Team Info Form
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My Team', style: Theme.of(context).textTheme.headlineSmall),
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
                              if (value == null || value.isEmpty) return 'Please enter a team name';
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Location, Year, Logo fields (similar structure)
                    // ...
                    ElevatedButton(
                      onPressed: _createOrUpdateTeam,
                      child: Text(_myTeam == null ? 'Create Team' : 'Update Team'),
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
                        Text('Opponents', style: Theme.of(context).textTheme.titleLarge),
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
                        Text('Schedule', style: Theme.of(context).textTheme.titleLarge),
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

  Widget _buildOpponentTable() {
    if (_opponents.isEmpty) return const Text('No opponents found.');
    return DataTable(
      columns: const [
        DataColumn(label: Text('Name')),
        DataColumn(label: Text('Year')),
      ],
      rows: _opponents.map((opp) {
        return DataRow(cells: [
          DataCell(Text(opp.name)),
          DataCell(Text(opp.year ?? '')),
        ]);
      }).toList(),
    );
  }

  Widget _buildScheduleTable() {
    if (_schedules.isEmpty) return const Text('No schedule data found.');
    return DataTable(
      columns: const [
        DataColumn(label: Text('Opponent')),
        DataColumn(label: Text('Date')),
        DataColumn(label: Text('Location')),
        DataColumn(label: Text('Home/Away')),
        DataColumn(label: Text('Result')),
      ],
      rows: _schedules.map((sch) {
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
