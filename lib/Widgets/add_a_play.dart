// add_a_play.dart (FOLDER LOCATION)
// This dialog lets the user enter play details and save them to Supabase.

import 'package:flutter/material.dart';
import '/Models/offensive_data.dart';
import 'package:provider/provider.dart';
import '/Services/offensive_services.dart';
import '/Services/team_services.dart';
import '/Controllers/offensive_controller.dart';

class AddPlayDialog extends StatefulWidget {
  final OffensiveDataService offensiveDataService = OffensiveDataService();
  final TeamDataService teamcontrol = TeamDataService();
  late Future<String?> teamId;

  AddPlayDialog({Key? key}) : super(key: key);

  @override
  _AddPlayDialogState createState() => _AddPlayDialogState();
}

class _AddPlayDialogState extends State<AddPlayDialog> {
  final _formKey = GlobalKey<FormState>();
  late Future<String?> teamId = widget.teamcontrol.getCurrTeamID();

  // Controllers for input fields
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
      );

      try {
        await widget.offensiveDataService.createOffensivePlay(newPlay);
        Provider.of<OffensiveController>(context, listen: false).fetchOffensiveData();
        Navigator.of(context).pop();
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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add New Play',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTextField(_personnelController, 'Personnel', true),
                _buildTextField(_formationController, 'Formation'),
                _buildTextField(_adjustmentController, 'Adjustment'),
                _buildTextField(_shiftController, 'Shift'),
                _buildTextField(_motionController, 'Motion'),
                _buildTextField(_runController, 'Run'),
                _buildTextField(_protectionController, 'Protection'),
                _buildTextField(_passController, 'Pass'),
                _buildTextField(_specialController, 'Special'),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: _savePlay,
          child: const Text('Save'),
        ),
      ],
    );
  }

  /// Helper method to create text fields with consistent styling
  Widget _buildTextField(TextEditingController controller, String label, [bool isRequired = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        validator: isRequired
            ? (value) => (value == null || value.isEmpty) ? 'Please enter $label' : null
            : null,
      ),
    );
  }
}
