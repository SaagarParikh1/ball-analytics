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

  // Sample lists of suggestions.
  // Replace these with your dynamic lists if available.
  final List<String> _personnelOptions = ['Personnel A', 'Personnel B', 'Personnel C'];
  final List<String> _formationOptions = ['Formation X', 'Formation Y', 'Formation Z'];
  final List<String> _adjustmentOptions = ['Adjustment 1', 'Adjustment 2'];
  final List<String> _shiftOptions = ['Shift Alpha', 'Shift Beta'];
  final List<String> _motionOptions = ['Motion One', 'Motion Two'];
  final List<String> _runOptions = ['Run Option 1', 'Run Option 2'];
  final List<String> _protectionOptions = ['Protection A', 'Protection B'];
  final List<String> _passOptions = ['Pass A', 'Pass B'];
  final List<String> _specialOptions = ['Special A', 'Special B'];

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

  /// Helper method that builds an autocomplete field.
  /// The user can select a suggestion or type a custom value.
  Widget _buildAutoCompleteField(
      TextEditingController controller, String label, List<String> options,
      [bool isRequired = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Autocomplete<String>(
        optionsBuilder: (TextEditingValue textEditingValue) {
          // When the field is empty, show all options.
          if (textEditingValue.text == '') {
            return options;
          }
          return options.where((String option) => option
              .toLowerCase()
              .contains(textEditingValue.text.toLowerCase()));
        },

        optionsViewBuilder: (BuildContext context,
          AutocompleteOnSelected<String> onSelected, Iterable<String> options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4.0,
            child: Container(
              width: 150, // Fixed width for the dropdown
              height: 100,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: options.length,
                itemBuilder: (BuildContext context, int index) {
                  final String option = options.elementAt(index);
                  return ListTile(
                    title: Text(
                      option,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      onSelected(option);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
        onSelected: (String selection) {
          controller.text = selection;
        },
        fieldViewBuilder: (
          BuildContext context,
          TextEditingController textEditingController,
          FocusNode focusNode,
          VoidCallback onFieldSubmitted,
        ) {
          // Ensure the initial value is set.
          textEditingController.text = controller.text;
          return TextFormField(
            controller: textEditingController,
            focusNode: focusNode,
            decoration: InputDecoration(
              labelText: label,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            validator: isRequired
                ? (value) =>
                    (value == null || value.isEmpty)
                        ? 'Please enter $label'
                        : null
                : null,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add New Play',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 8.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                _buildAutoCompleteField(
                    _personnelController, 'Personnel', _personnelOptions, true),
                _buildAutoCompleteField(
                    _formationController, 'Formation', _formationOptions),
                _buildAutoCompleteField(
                    _adjustmentController, 'Adjustment', _adjustmentOptions),
                _buildAutoCompleteField(
                    _shiftController, 'Shift', _shiftOptions),
                _buildAutoCompleteField(
                    _motionController, 'Motion', _motionOptions),
                _buildAutoCompleteField(
                    _runController, 'Run', _runOptions),
                _buildAutoCompleteField(
                    _protectionController, 'Protection', _protectionOptions),
                _buildAutoCompleteField(
                    _passController, 'Pass', _passOptions),
                _buildAutoCompleteField(
                    _specialController, 'Special', _specialOptions),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: Colors.red),
          ),
        ),
        ElevatedButton(
          onPressed: _savePlay,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
