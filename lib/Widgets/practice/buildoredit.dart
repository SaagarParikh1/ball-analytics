// buildoredit.dart
import 'package:flutter/material.dart';

/// Dialog for choosing between creating or opening a practice or game plan
class BuildOrEditDialog extends StatelessWidget {
  const BuildOrEditDialog({Key? key}) : super(key: key);

  /// Shows the dialog and returns the selected option
  static Future<String?> show(BuildContext context) async {
    return showDialog<String>(
      context: context,
      builder: (context) => const BuildOrEditDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: 500, // Increased width
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Choose an Option',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            _buildOptionButton(
              context,
              'New Practice',
              'Create a new practice plan',
              Icons.add_circle_outline,
              'newPractice',
            ),
            const SizedBox(height: 16),
            _buildOptionButton(
              context,
              'Open Practice',
              'Open an existing practice plan',
              Icons.folder_open,
              'openPractice',
            ),
            const SizedBox(height: 16),
            _buildOptionButton(
              context,
              'New Game Plan',
              'Create a new game plan',
              Icons.add_circle_outline,
              'newGamePlan',
            ),
            const SizedBox(height: 16),
            _buildOptionButton(
              context,
              'Open Game Plan',
              'Open an existing game plan',
              Icons.folder_open,
              'openGamePlan',
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    String value,
  ) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(16.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => Navigator.of(context).pop(value),
        child: Row(
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
