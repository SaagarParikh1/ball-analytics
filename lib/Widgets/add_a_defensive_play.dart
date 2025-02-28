// add_a_defensive_play.dart
import 'package:flutter/material.dart';
import '/Models/defensive_data.dart';
import 'package:provider/provider.dart';
import '/Services/defensive_services.dart';
import '/Services/team_services.dart';
import '/Controllers/defensive_controller.dart';

class AddDefensivePlayDialog extends StatefulWidget {
  final DefensiveDataService defensiveDataService = DefensiveDataService();
  final TeamDataService teamControl = TeamDataService();
  late Future<String?> teamId;

  AddDefensivePlayDialog({Key? key}) : super(key: key);

  @override
  _AddDefensivePlayDialogState createState() => _AddDefensivePlayDialogState();
}

class _AddDefensivePlayDialogState extends State<AddDefensivePlayDialog> {
  final _formKey = GlobalKey<FormState>();
  late Future<String?> teamId = widget.teamControl.getCurrTeamID();

  // Controllers for defensive play input fields
  final TextEditingController _schemeController = TextEditingController();
  final TextEditingController _boxController = TextEditingController();
  final TextEditingController _frontController = TextEditingController();
  final TextEditingController _stuntController = TextEditingController();
  final TextEditingController _blitzController = TextEditingController();
  final TextEditingController _coverageController = TextEditingController();
  final TextEditingController _specialController = TextEditingController();

  @override
  void initState() {
    super.initState();
    teamId = widget.teamControl.getCurrTeamID();
  }

  @override
  void dispose() {
    _schemeController.dispose();
    _boxController.dispose();
    _frontController.dispose();
    _stuntController.dispose();
    _blitzController.dispose();
    _coverageController.dispose();
    _specialController.dispose();
    super.dispose();
  }

  Future<void> _saveDefensivePlay() async {
    if (_formKey.currentState!.validate()) {
      String? resolvedTeamId = await teamId;
      final newPlay = DefensiveData(
        scheme: _schemeController.text.trim(),
        box: _boxController.text.trim(),
        front: _frontController.text.trim(),
        stunt: _stuntController.text.trim(),
        blitz: _blitzController.text.trim(),
        coverage: _coverageController.text.trim(),
        special: _specialController.text.trim(),
        team_id: resolvedTeamId ?? '',
      );

      try {
        await widget.defensiveDataService.createDefensivePlay(newPlay);
        Provider.of<DefensiveController>(context, listen: false)
            .fetchDefensiveData();
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Defensive Play Saved Successfully!')),
        );
      } catch (e) {
        print('Error creating defensive play: $e');
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add New Defensive Play',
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
                _buildTextField(_schemeController, 'Scheme', true),
                _buildTextField(_boxController, 'Box', true),
                _buildTextField(_frontController, 'Front', true),
                _buildTextField(_stuntController, 'Stunt', true),
                _buildTextField(_blitzController, 'Blitz', true),
                _buildTextField(_coverageController, 'Coverage', true),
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
          onPressed: _saveDefensivePlay,
          child: const Text('Save'),
        ),
      ],
    );
  }

  /// Helper method to create text fields with consistent styling.
  Widget _buildTextField(TextEditingController controller, String label,
      [bool isRequired = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        validator: isRequired
            ? (value) =>
                (value == null || value.isEmpty) ? 'Please enter $label' : null
            : null,
      ),
    );
  }
}
