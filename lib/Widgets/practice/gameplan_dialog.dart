import 'package:flutter/material.dart';

/// Dialog for creating or editing a game plan
class GamePlanDialog extends StatefulWidget {
  final String? gamePlanId;
  final String? gamePlanName;
  final String? gamePlanDescription;
  final String? opponentName;

  const GamePlanDialog({
    Key? key,
    this.gamePlanId,
    this.gamePlanName,
    this.gamePlanDescription,
    this.opponentName,
  }) : super(key: key);

  /// Shows the dialog and returns the game plan data
  static Future<Map<String, String>?> show(
    BuildContext context, {
    String? gamePlanId,
    String? gamePlanName,
    String? gamePlanDescription,
    String? opponentName,
  }) async {
    return showDialog<Map<String, String>>(
      context: context,
      builder: (context) => GamePlanDialog(
        gamePlanId: gamePlanId,
        gamePlanName: gamePlanName,
        gamePlanDescription: gamePlanDescription,
        opponentName: opponentName,
      ),
    );
  }

  @override
  State<GamePlanDialog> createState() => _GamePlanDialogState();
}

class _GamePlanDialogState extends State<GamePlanDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _opponentController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.gamePlanName);
    _descriptionController = TextEditingController(text: widget.gamePlanDescription);
    _opponentController = TextEditingController(text: widget.opponentName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _opponentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: 600, // Increased width
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.gamePlanId == null ? 'Create Game Plan' : 'Edit Game Plan',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Game Plan Name',
                border: OutlineInputBorder(),
                hintText: 'Enter game plan name',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _opponentController,
              decoration: const InputDecoration(
                labelText: 'Opponent Name',
                border: OutlineInputBorder(),
                hintText: 'Enter opponent name',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                hintText: 'Enter game plan description',
              ),
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    if (_nameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a game plan name'),
                        ),
                      );
                      return;
                    }
                    if (_opponentController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter an opponent name'),
                        ),
                      );
                      return;
                    }
                    Navigator.of(context).pop({
                      'name': _nameController.text,
                      'description': _descriptionController.text,
                      'opponent': _opponentController.text,
                    });
                  },
                  child: Text(widget.gamePlanId == null ? 'Create' : 'Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} 