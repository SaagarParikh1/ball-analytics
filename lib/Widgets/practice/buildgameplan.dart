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

  List<String> _situations = [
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
    // ... up to 20
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Game Plan'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 400,
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: _opponentController,
                decoration: const InputDecoration(labelText: 'Opponent'),
              ),
              TextField(
                controller: _compDateController,
                decoration:
                    const InputDecoration(labelText: 'Competition Date'),
              ),
              const SizedBox(height: 10),
              const Text(
                'Situations (Up to 20)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ..._situations.map((situation) => Card(
                    child: ListTile(
                      title: Text(situation),
                      subtitle:
                          const Text('Drag & drop plays here (placeholder).'),
                    ),
                  )),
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

  void _onCreatePressed() {
    final Map<String, dynamic> gamePlanData = {
      'title': _titleController.text,
      'opponent': _opponentController.text,
      'compDate': _compDateController.text,
      'situations': _situations,
    };

    Navigator.pop(context, gamePlanData);
  }
}
