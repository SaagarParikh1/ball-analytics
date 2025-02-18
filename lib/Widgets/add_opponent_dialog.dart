import 'package:flutter/material.dart';
import '/Models/opponent_data.dart';
import '/Services/opponent_services.dart';


/// A widget that shows an AlertDialog to create a new Opponent.
class AddOpponentDialog extends StatefulWidget {
  final OpponentService opponentService;
  final VoidCallback onOpponentAdded;

  const AddOpponentDialog({
    Key? key,
    required this.opponentService,
    required this.onOpponentAdded,
  }) : super(key: key);

  @override
  _AddOpponentDialogState createState() => _AddOpponentDialogState();
}

class _AddOpponentDialogState extends State<AddOpponentDialog> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _yearCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create a new Opponent'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Opponent Name'),
            ),
            TextField(
              controller: _yearCtrl,
              decoration: const InputDecoration(labelText: 'Year'),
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
            final opponent = OpponentData(
              name: _nameCtrl.text.trim(),
              year: _yearCtrl.text.trim(),
            );
            try {
              await widget.opponentService.createOpponent(opponent);
              // Close dialog
              Navigator.of(context).pop();
              // Call the callback to refresh the list in the parent
              widget.onOpponentAdded();
            } catch (e) {
              print('Error creating opponent: $e');
              Navigator.of(context).pop();
            }
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
