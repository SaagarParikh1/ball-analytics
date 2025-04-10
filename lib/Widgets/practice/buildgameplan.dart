// buildgameplan.dart
import 'package:flutter/material.dart';

class BuildGamePlanDialog extends StatefulWidget {
  const BuildGamePlanDialog({Key? key}) : super(key: key);

  @override
  State<BuildGamePlanDialog> createState() => _BuildGamePlanDialogState();
}

class _BuildGamePlanDialogState extends State<BuildGamePlanDialog> {
  final TextEditingController _titleController =
      TextEditingController(text: 'My Game Plan');
  final TextEditingController _opponentController =
      TextEditingController(text: 'Rival High');
  final TextEditingController _compDateController =
      TextEditingController(text: '2025-10-02');

  // List of all possible situations
  final List<String> _allSituations = [
    'Opening Plays',
    'Backed Up 1st and 10',
    '2nd and Short',
    '2nd and Medium',
    '2nd and Long',
    '3rd and Short',
    '3rd and Medium',
    '3rd and Long',
    'Red Zone',
    'Goal Line',
    '2-Point Plays',
    '4th and Short',
    '4th and Medium',
    '4th and Long',
    'Hail Mary',
    'Onside Kick',
    'Two-Minute Drill',
    'End of Game',
    'Special Teams',
    'Trick Plays',
  ];

  // Selected situations (up to 20)
  List<String> _selectedSituations = [];

  @override
  void initState() {
    super.initState();
    // Initialize with first 5 situations
    _selectedSituations = _allSituations.sublist(0, 5);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Game Plan'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Game Plan Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _opponentController,
                decoration: const InputDecoration(
                  labelText: 'Opponent',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _compDateController,
                decoration: const InputDecoration(
                  labelText: 'Competition Date',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Situations (Up to 20)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${_selectedSituations.length}/20 selected',
                    style: TextStyle(
                      color: _selectedSituations.length >= 20 ? Colors.red : Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _buildSituationsList(),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, null),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _onCreatePressed,
          child: const Text('Create'),
        ),
      ],
    );
  }

  Widget _buildSituationsList() {
    return Column(
      children: [
        // Selected situations
        ..._selectedSituations.map((situation) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(situation),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      _selectedSituations.remove(situation);
                    });
                  },
                ),
              ),
            )),
        
        // Add situation dropdown
        if (_selectedSituations.length < 20)
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Add a situation',
              border: OutlineInputBorder(),
            ),
            items: _allSituations
                .where((situation) => !_selectedSituations.contains(situation))
                .map((situation) {
              return DropdownMenuItem<String>(
                value: situation,
                child: Text(situation),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedSituations.add(value);
                });
              }
            },
          ),
      ],
    );
  }

  void _onCreatePressed() {
    final Map<String, dynamic> gamePlanData = {
      'title': _titleController.text,
      'opponent': _opponentController.text,
      'compDate': _compDateController.text,
      'situations': _selectedSituations,
    };

    Navigator.pop(context, gamePlanData);
  }
}
