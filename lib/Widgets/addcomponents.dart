// addcomponents.dart (FOLDER LOCATION)
// Add Components Dialog Widget: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import 'package:flutter/material.dart';
import '/Services/offensive_services.dart';
import '/Services/team_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

class AddComponentsDialog extends StatefulWidget {
  final OffensiveDataService offensiveDataService = OffensiveDataService();
  final TeamDataService teamcontrol = TeamDataService();

  AddComponentsDialog({Key? key}) : super(key: key);

  @override
  _AddComponentsDialogState createState() => _AddComponentsDialogState();
}

class _AddComponentsDialogState extends State<AddComponentsDialog> {
  String selectedComponent = 'Personnel';
  final List<String> components = [
    'Personnel',
    'Formation',
    'Adjustment',
    'Shift',
    'Motion',
    'Run',
    'Protection',
    'Pass',
    'Special',
  ];
  final List<String> addedComponents = [];
  final TextEditingController componentController = TextEditingController();
  String? teamId;
  bool isButtonEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadTeamId();
    componentController.addListener(_updateButtonState); 
  }

  @override
  void dispose() {
    componentController.dispose();
    super.dispose();
  }

  Future<void> _loadTeamId() async {
    teamId = await widget.teamcontrol.getCurrTeamID();
    setState(() {}); // ✅ Update state once team ID is loaded
  }

  void _updateButtonState() {
    setState(() {
      isButtonEnabled = true;
    });
  }


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Components'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Dropdown to select the variable/component.
            DropdownButtonFormField<String>(
              value: selectedComponent,
              items: components
                  .map((component) => DropdownMenuItem(
                        value: component,
                        child: Text(component),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedComponent = value!;
                });
              },
              decoration: const InputDecoration(labelText: 'Select Variable'),
            ),
            const SizedBox(height: 10),
            // Text field to add a component value.
            TextFormField(
              controller: componentController,
              decoration: const InputDecoration(labelText: 'Component Value'),
              onChanged: (value) {
                setState(() {}); // ✅ This updates the UI when text is entered
              },
              onFieldSubmitted: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    addedComponents.add(value);
                    componentController.clear();
                  });
                }
              },
            ),
            const SizedBox(height: 10),
            // Display added components.
            if (addedComponents.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Added Components:'),
                  ...addedComponents
                      .map((comp) => ListTile(title: Text(comp)))
                      .toList(),
                ],
              ),
          ],
        ),
      ),
      actions: [
        // Cancel button.
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        // Submit button.
        ElevatedButton(
          onPressed: () async{
           String componentValue = componentController.text.trim();
    
          if (componentValue.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Please enter a component value!')),
            );
            return;
          }

          try {
            await widget.offensiveDataService.addComponent(
              selectedComponent,  
              componentValue,
              await teamId ?? '',
          );

          print('Added Component: $selectedComponent - $componentValue');
          Navigator.of(context).pop(true);
          } catch (e) {
            print('Error adding component: $e');
          }
        } : null,
          child: const Text('Submit'),
        ),
      ],
    );
  }
}

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Add Components Dialog Widget: END