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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add Component',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: DropdownButtonFormField<String>(
          value: selectedComponent,
          decoration: InputDecoration(
            labelText: 'Select Component',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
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
          validator: (value) => value == null ? 'Please select a component' : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: selectedComponent == null
              ? null
              : () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$selectedComponent Added (Not Implemented)')),
                  );
                },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
