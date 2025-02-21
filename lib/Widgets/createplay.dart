/*
// createplay.dart (FOLDER LOCATION)
// Create Play Dialog Widget: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES, CONTROLLERS, AND WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
// 1.2 IMPORT CONTROLLERS
import '/Controllers/offensive_controller.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

class CreatePlayDialog extends StatefulWidget {
  final OffensiveController offensiveController;
  const CreatePlayDialog({Key? key, required this.offensiveController}) : super(key: key);

  @override
  _CreatePlayDialogState createState() => _CreatePlayDialogState();
}

class _CreatePlayDialogState extends State<CreatePlayDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Offensive Play'),
      content: SingleChildScrollView(
        child: Form(
          key: widget.offensiveController.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Personnel Field
              TextFormField(
                controller: widget.offensiveController.personnelController,
                decoration: const InputDecoration(labelText: 'Personnel'),
              ),
              // Formation Field
              TextFormField(
                controller: widget.offensiveController.formationController,
                decoration: const InputDecoration(labelText: 'Formation'),
              ),
              // Adjustment Field
              TextFormField(
                controller: widget.offensiveController.adjustmentController,
                decoration: const InputDecoration(labelText: 'Adjustment'),
              ),
              // Shift Field
              TextFormField(
                controller: widget.offensiveController.shiftController,
                decoration: const InputDecoration(labelText: 'Shift'),
              ),
              // Motion Field
              TextFormField(
                controller: widget.offensiveController.motionController,
                decoration: const InputDecoration(labelText: 'Motion'),
              ),
              // Run Field
              TextFormField(
                controller: widget.offensiveController.runController,
                decoration: const InputDecoration(labelText: 'Run'),
              ),
              // Protection Field
              TextFormField(
                controller: widget.offensiveController.protectionController,
                decoration: const InputDecoration(labelText: 'Protection'),
              ),
              // Pass Field
              TextFormField(
                controller: widget.offensiveController.passController,
                decoration: const InputDecoration(labelText: 'Pass'),
              ),
              // Special Field
              TextFormField(
                controller: widget.offensiveController.specialController,
                decoration: const InputDecoration(labelText: 'Special'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        // Cancel button
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        // Submit button: creates or updates the play.
        ElevatedButton(
          onPressed: () async {
            await widget.offensiveController.createOrUpdateOffensivePlay();
            Navigator.of(context).pop(true);
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Create Play Dialog Widget: END
*/