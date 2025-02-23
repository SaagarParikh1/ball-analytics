// add_a_component.dart (FOLDER LOCATION)
// This dialog shows a dropdown to select a component (e.g., Personnel, Formation, etc.)
// Currently, it only demonstrates the UI since backend functionality isn't implemented.

import 'package:flutter/material.dart';

class AddComponentDialog extends StatefulWidget {
  @override
  _AddComponentDialogState createState() => _AddComponentDialogState();
}

class _AddComponentDialogState extends State<AddComponentDialog> {
  String? selectedComponent;

  final List<String> componentOptions = [
    'Personnel',
    'Formation',
    'Adjustment',
    'Shift',
    'Motion',
    'Run',
    'Protection',
    'Pass',
    'Special'
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Component'),
      content: DropdownButtonFormField<String>(
        value: selectedComponent,
        items: componentOptions.map((component) {
          return DropdownMenuItem(
            value: component,
            child: Text(component),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            selectedComponent = value;
          });
        },
        decoration: const InputDecoration(labelText: 'Select Component'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(), 
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            // For now, simply show a placeholder message
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Component Added (Not Implemented)')),
            );
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
