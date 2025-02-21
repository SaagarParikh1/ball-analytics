// addcomponents.dart (FOLDER LOCATION)
// Add Components Dialog Widget: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import 'package:flutter/material.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

class AddComponentsDialog extends StatefulWidget {
  const AddComponentsDialog({Key? key}) : super(key: key);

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

  @override
  void dispose() {
    componentController.dispose();
    super.dispose();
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
          onPressed: () {
            // Handle added components as needed.
            print('Components for $selectedComponent: $addedComponents');
            Navigator.of(context).pop(true);
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Add Components Dialog Widget: END