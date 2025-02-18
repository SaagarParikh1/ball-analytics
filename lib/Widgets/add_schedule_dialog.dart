import 'package:flutter/material.dart';
import '/Models/schedule_data.dart';
import '/Services/schedule_services.dart';

/// A widget that shows an AlertDialog to add a new game to the schedule.
class AddScheduleDialog extends StatefulWidget {
  final ScheduleService scheduleService;
  final VoidCallback onScheduleAdded;

  const AddScheduleDialog({
    Key? key,
    required this.scheduleService,
    required this.onScheduleAdded,
  }) : super(key: key);

  @override
  _AddScheduleDialogState createState() => _AddScheduleDialogState();
}

class _AddScheduleDialogState extends State<AddScheduleDialog> {
  final TextEditingController _opponentCtrl = TextEditingController();
  final TextEditingController _dateCtrl = TextEditingController();
  final TextEditingController _locationCtrl = TextEditingController();
  final TextEditingController _resultCtrl = TextEditingController();
  bool _homeAway = true; // default to home

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Game to Schedule'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _opponentCtrl,
              decoration: const InputDecoration(labelText: 'Opponent Name'),
            ),
            TextField(
              controller: _dateCtrl,
              decoration: const InputDecoration(
                labelText: 'Date (YYYY-MM-DD HH:mm)',
              ),
            ),
            TextField(
              controller: _locationCtrl,
              decoration: const InputDecoration(labelText: 'Location'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Home or Away'),
                Switch(
                  value: _homeAway,
                  onChanged: (val) {
                    setState(() {
                      _homeAway = val;
                    });
                  },
                ),
                Text(_homeAway ? 'Home' : 'Away'),
              ],
            ),
            TextField(
              controller: _resultCtrl,
              decoration: const InputDecoration(labelText: 'Result'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            try {
              DateTime? parsedDate;
              if (_dateCtrl.text.isNotEmpty) {
                parsedDate = DateTime.tryParse(_dateCtrl.text.trim());
              }

              final scheduleData = ScheduleData(
                opponent: _opponentCtrl.text.trim(),
                date: parsedDate,
                location: _locationCtrl.text.trim(),
                homeOrAway: _homeAway,
                result: _resultCtrl.text.trim(),
              );

              await widget.scheduleService.createSchedule(scheduleData);
              Navigator.of(context).pop();
              widget.onScheduleAdded();
            } catch (e) {
              print('Error creating schedule: $e');
              Navigator.of(context).pop();
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
