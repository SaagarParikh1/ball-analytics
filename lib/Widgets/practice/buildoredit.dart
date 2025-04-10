// buildoredit.dart
import 'package:flutter/material.dart';

class BuildOrEditDialog {
  // This can be a static method, or you can make it a separate widget.
  static Future<String?> show(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Choose an Option'),
          content: SizedBox(
            height: 200,
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, 'newPractice'),
                  child: const Text('Create a New Practice'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, 'openPractice'),
                  child: const Text('Open an Old Practice'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, 'newGamePlan'),
                  child: const Text('Create a New Game Plan'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, 'openGamePlan'),
                  child: const Text('Open an Old Game Plan'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
