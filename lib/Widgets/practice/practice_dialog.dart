import 'package:flutter/material.dart';

/// Dialog for creating or editing a practice plan
class PracticeDialog extends StatefulWidget {
  final String? practiceId;
  final String? practiceName;
  final String? practiceDescription;

  const PracticeDialog({
    Key? key,
    this.practiceId,
    this.practiceName,
    this.practiceDescription,
  }) : super(key: key);

  /// Shows the dialog and returns the practice data
  static Future<Map<String, String>?> show(
    BuildContext context, {
    String? practiceId,
    String? practiceName,
    String? practiceDescription,
  }) async {
    return showDialog<Map<String, String>>(
      context: context,
      builder: (context) => PracticeDialog(
        practiceId: practiceId,
        practiceName: practiceName,
        practiceDescription: practiceDescription,
      ),
    );
  }

  @override
  State<PracticeDialog> createState() => _PracticeDialogState();
}

class _PracticeDialogState extends State<PracticeDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.practiceName);
    _descriptionController = TextEditingController(text: widget.practiceDescription);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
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
              widget.practiceId == null ? 'Create Practice' : 'Edit Practice',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Practice Name',
                border: OutlineInputBorder(),
                hintText: 'Enter practice name',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                hintText: 'Enter practice description',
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
                          content: Text('Please enter a practice name'),
                        ),
                      );
                      return;
                    }
                    Navigator.of(context).pop({
                      'name': _nameController.text,
                      'description': _descriptionController.text,
                    });
                  },
                  child: Text(widget.practiceId == null ? 'Create' : 'Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} 