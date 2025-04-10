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
      'id': 'drill_$index',
      'name': 'Drill ${index + 1}',
      'type': 'Individual',
      'tempo': 'Touch',
      'numPeriods': 1,
      'plays': [],
    };
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Practice'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Practice Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _practiceTitleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _practiceDateController,
                decoration: const InputDecoration(
                  labelText: 'Date',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _practiceLocationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _practiceDressController,
                decoration: const InputDecoration(
                  labelText: 'Dress',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _practiceTypeController,
                decoration: const InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _practiceTimePerPeriodController,
                      decoration: const InputDecoration(
                        labelText: 'Time per Period (minutes)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _practiceNumOfPeriodsController,
                      decoration: const InputDecoration(
                        labelText: 'Number of Periods',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Practice Drills',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
      children: List.generate(15, (index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Drill ${index + 1}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _practiceDrills[index]['type'],
                        decoration: const InputDecoration(
                          labelText: 'Drill Type',
                          border: OutlineInputBorder(),
                        ),
                        items: _drillTypes.map((type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _practiceDrills[index]['type'] = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _practiceDrills[index]['tempo'],
                        decoration: const InputDecoration(
                          labelText: 'Tempo',
                          border: OutlineInputBorder(),
                        ),
                        items: _tempoTypes.map((tempo) {
                          return DropdownMenuItem<String>(
                            value: tempo,
                            child: Text(tempo),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _practiceDrills[index]['tempo'] = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          labelText: 'Number of Periods',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        controller: TextEditingController(
                          text: _practiceDrills[index]['numPeriods'].toString(),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _practiceDrills[index]['numPeriods'] = int.tryParse(value) ?? 1;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _onCreatePressed() {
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
