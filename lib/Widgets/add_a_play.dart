// add_a_play.dart (FOLDER LOCATION)
// This dialog lets the user enter play details and save them to Supabase.

import 'package:flutter/material.dart';
import '/Models/offensive_data.dart';
import '/Services/offensive_services.dart';
import '/Controllers/offensive_controller.dart';
import '/Services/team_services.dart';

class AddPlayDialog extends StatefulWidget {
  final OffensiveDataService offensiveDataService = OffensiveDataService();
  final TeamDataService teamcontrol = TeamDataService();
  //sfinal VoidCallback onPlayAdded;
  late Future<String?> teamId;

  AddPlayDialog({
    Key? key,
    // required this.offensiveDataService,
    // required this.onPlayAdded,
    // required this.teamId,
  }) : super(key: key);

  @override
  _AddPlayDialogState createState() => _AddPlayDialogState();
}

class _AddPlayDialogState extends State<AddPlayDialog> {
  final _formKey = GlobalKey<FormState>();
  late Future<String?> teamId = widget.teamcontrol.getCurrTeamID();

  // Local controllers for input fields
  final TextEditingController _personnelController = TextEditingController();
  final TextEditingController _formationController = TextEditingController();
  final TextEditingController _adjustmentController = TextEditingController();
  final TextEditingController _shiftController = TextEditingController();
  final TextEditingController _motionController = TextEditingController();
  final TextEditingController _runController = TextEditingController();
  final TextEditingController _protectionController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _specialController = TextEditingController();

  @override
  void initState() {
    super.initState();
    teamId = widget.teamcontrol.getCurrTeamID();
    //print(teamId);
  }

  @override
  void dispose() {
    _personnelController.dispose();
    _formationController.dispose();
    _adjustmentController.dispose();
    _shiftController.dispose();
    _motionController.dispose();
    _runController.dispose();
    _protectionController.dispose();
    _passController.dispose();
    _specialController.dispose();
    super.dispose();
  }

  Future<void> _savePlay() async {
    if (_formKey.currentState!.validate()) {
      String? resolvedTeamId = await teamId;
      // Create an OffensiveData instance with local values
      final newPlay = OffensiveData(
        personnel: _personnelController.text.trim(),
        formation: _formationController.text.trim(),
        adjustment: _adjustmentController.text.trim(),
        team_id: resolvedTeamId ?? '',
        motion: _motionController.text.trim(),
        run: _runController.text.trim(),
        protection: _protectionController.text.trim(),
        pass: _passController.text.trim(),
        special: _specialController.text.trim(),
        //team_id: (await widget.teamId) ?? '',
      );

      try {
        // Save the play to Supabase
        await widget.offensiveDataService.createOffensivePlay(newPlay);
        Navigator.of(context).pop(); // Close the dialog
        //widget.onPlayAdded(); // Callback to refresh data
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Play Saved Successfully!')),
        );
      } catch (e) {
        print('Error creating play: $e');
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Play'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _personnelController,
                decoration: const InputDecoration(labelText: 'Personnel'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter personnel';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _formationController,
                decoration: const InputDecoration(labelText: 'Formation'),
              ),
              TextFormField(
                controller: _adjustmentController,
                decoration: const InputDecoration(labelText: 'Adjustment'),
              ),
              TextFormField(
                controller: _shiftController,
                decoration: const InputDecoration(labelText: 'Shift'),
              ),
              TextFormField(
                controller: _motionController,
                decoration: const InputDecoration(labelText: 'Motion'),
              ),
              TextFormField(
                controller: _runController,
                decoration: const InputDecoration(labelText: 'Run'),
              ),
              TextFormField(
                controller: _protectionController,
                decoration: const InputDecoration(labelText: 'Protection'),
              ),
              TextFormField(
                controller: _passController,
                decoration: const InputDecoration(labelText: 'Pass'),
              ),
              TextFormField(
                controller: _specialController,
                decoration: const InputDecoration(labelText: 'Special'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(), 
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _savePlay,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
