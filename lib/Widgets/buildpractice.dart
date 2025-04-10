// buildpractice.dart
import 'package:flutter/material.dart';

class BuildPracticeDialog extends StatefulWidget {
  const BuildPracticeDialog({Key? key}) : super(key: key);

  @override
  State<BuildPracticeDialog> createState() => _BuildPracticeDialogState();
}

class _BuildPracticeDialogState extends State<BuildPracticeDialog> {
  final TextEditingController _practiceTitleController =
      TextEditingController(text: 'Sample Practice Title');
  final TextEditingController _practiceDateController =
      TextEditingController(text: '2025-04-09');
  final TextEditingController _practiceLocationController =
      TextEditingController(text: 'Practice Field #1');
  final TextEditingController _practiceDressController =
      TextEditingController(text: 'Full Pads');
  final TextEditingController _practiceTypeController =
      TextEditingController(text: 'Regular Season Practice');
  final TextEditingController _practiceTimePerPeriodController =
      TextEditingController(text: '10');
  final TextEditingController _practiceNumOfPeriodsController =
      TextEditingController(text: '12');

  final List<String> _drillTypes = [
    'Individual',
    'Combo',
    'Skelly',
    'Team',
    'Routes on Air (ROA)',
    'Warm-Up',
  ];

  final List<String> _tempoTypes = [
    'Touch',
    'Thud',
    'Live',
  ];

  // For up to 15 drills
  List<Map<String, dynamic>> _practiceDrills = List.generate(15, (index) {
    return {
      'drillType': 'Individual',
      'tempo': 'Touch',
      'numPeriods': 1,
    };
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Practice'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 400,
          child: Column(
            children: [
              TextField(
                controller: _practiceTitleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: _practiceDateController,
                decoration: const InputDecoration(labelText: 'Date'),
              ),
              TextField(
                controller: _practiceLocationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              TextField(
                controller: _practiceDressController,
                decoration: const InputDecoration(labelText: 'Dress'),
              ),
              TextField(
                controller: _practiceTypeController,
                decoration: const InputDecoration(labelText: 'Type'),
              ),
              TextField(
                controller: _practiceTimePerPeriodController,
                decoration:
                    const InputDecoration(labelText: 'Time per Period'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: _practiceNumOfPeriodsController,
                decoration:
                    const InputDecoration(labelText: 'Number of Periods'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              _buildDrillsList(),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, null), // user canceled
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _onCreatePressed,
          child: const Text('Create'),
        ),
      ],
    );
  }

  Widget _buildDrillsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Drills (up to 15)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        for (int i = 0; i < _practiceDrills.length; i++)
          Row(
            children: [
              // Drill type
              Expanded(
                flex: 3,
                child: DropdownButton<String>(
                  value: _practiceDrills[i]['drillType'],
                  onChanged: (newValue) {
                    setState(() {
                      _practiceDrills[i]['drillType'] = newValue!;
                    });
                  },
                  items: _drillTypes.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem(value: value, child: Text(value));
                  }).toList(),
                ),
              ),
              // Tempo
              Expanded(
                flex: 2,
                child: DropdownButton<String>(
                  value: _practiceDrills[i]['tempo'],
                  onChanged: (newValue) {
                    setState(() {
                      _practiceDrills[i]['tempo'] = newValue!;
                    });
                  },
                  items: _tempoTypes.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem(value: value, child: Text(value));
                  }).toList(),
                ),
              ),
              // # of periods
              Expanded(
                flex: 2,
                child: TextField(
                  decoration: const InputDecoration(labelText: '# Periods'),
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    setState(() {
                      _practiceDrills[i]['numPeriods'] =
                          int.tryParse(val) ?? 1;
                    });
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }

  void _onCreatePressed() {
    // Collect all data & pop back
    // In a real app, you’d likely pass to the controller, then close the dialog
    // For demonstration, we’ll just send back a map
    final Map<String, dynamic> practiceData = {
      'title': _practiceTitleController.text,
      'date': _practiceDateController.text,
      'location': _practiceLocationController.text,
      'dress': _practiceDressController.text,
      'type': _practiceTypeController.text,
      'timePerPeriod': _practiceTimePerPeriodController.text,
      'numOfPeriods': _practiceNumOfPeriodsController.text,
      'drills': _practiceDrills,
    };

    Navigator.pop(context, practiceData);
  }
}
