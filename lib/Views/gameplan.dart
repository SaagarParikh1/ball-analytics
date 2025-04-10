// gameplan.dart
import 'package:flutter/material.dart';

// Your custom navbar
import '/Widgets/navigation/appnavbar.dart'; 

// The separate dialogs
import '/Widgets/practice/buildoredit.dart';
import '/Widgets/practice/buildpractice.dart';
import '/Widgets/practice/buildgameplan.dart';

class GamePlanPage extends StatefulWidget {
  const GamePlanPage({Key? key}) : super(key: key);

  @override
  _GamePlanPageState createState() => _GamePlanPageState();
}

class _GamePlanPageState extends State<GamePlanPage> {
  // Store whether user has "finalized" a practice or game plan
  Map<String, dynamic>? _practiceData;
  Map<String, dynamic>? _gamePlanData;

  @override
  void initState() {
    super.initState();
    // Automatically show "Choose an Option" pop-up
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBuildOrEditDialog();
    });
  }

  Future<void> _showBuildOrEditDialog() async {
    final result = await BuildOrEditDialog.show(context);

    switch (result) {
      case 'newPractice':
        await _showBuildPracticeDialog();
        break;
      case 'openPractice':
        // If you want to handle opening an old practice
        // ...
        break;
      case 'newGamePlan':
        await _showBuildGamePlanDialog();
        break;
      case 'openGamePlan':
        // If you want to handle opening an old game plan
        // ...
        break;
      default:
        // user closed without selection
        break;
    }

    setState(() {});
  }

  Future<void> _showBuildPracticeDialog() async {
    final data = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => const BuildPracticeDialog(),
    );
    if (data != null) {
      setState(() {
        _practiceData = data;
      });
    }
  }

  Future<void> _showBuildGamePlanDialog() async {
    final data = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => const BuildGamePlanDialog(),
    );
    if (data != null) {
      setState(() {
        _gamePlanData = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppNavbar(),
            const SizedBox(height: 10),
            // If we have either practiceData or gamePlanData, show the "split view"
            // Otherwise, show a prompt to pick an option
            if (_practiceData == null && _gamePlanData == null)
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton(
                  onPressed: _showBuildOrEditDialog,
                  child: const Text('Choose an Option'),
                ),
              )
            else
              _buildSplitView(),
          ],
        ),
      ),
    );
  }

  Widget _buildSplitView() {
    // We have _practiceData or _gamePlanData from the user
    // Show left side as "Search Plays" area
    // Show right side as a "Digital PDF Preview"
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side: Search
          Expanded(
            flex: 1,
            child: _buildSearchPlaysArea(),
          ),
          const SizedBox(width: 10),
          // Right side: "PDF preview"
          Expanded(
            flex: 2,
            child: _buildPdfPreview(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchPlaysArea() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Search Plays', style: TextStyle(fontSize: 20)),
        // Simple search text field
        TextField(
          decoration: const InputDecoration(
            labelText: 'Search for plays...',
          ),
          onChanged: (val) {
            // filter logic or pass to your controller
          },
        ),
        const SizedBox(height: 10),
        Expanded(
          child: Container(
            // Just a placeholder list
            color: Colors.grey[200],
            child: ListView.builder(
              itemCount: 10, // fake data
              itemBuilder: (ctx, i) {
                return ListTile(
                  title: Text('Play #$i'),
                  subtitle: const Text('Drag & drop (placeholder)'),
                  onTap: () {
                    // Placeholder for adding to PDF
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPdfPreview() {
    // This container simulates your "PDF" or "Practice Sheet" or "GamePlan" preview
    // In reality, you may use a PDF library to generate a real preview or build
    // a custom UI that you eventually export to PDF
    return Container(
      height: 600,
      color: Colors.white,
      padding: const EdgeInsets.all(10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_practiceData != null) ...[
              Text('Practice: ${_practiceData!['title']}',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Date: ${_practiceData!['date']}'),
              Text('Location: ${_practiceData!['location']}'),
              // ... any other practice data
            ],
            if (_gamePlanData != null) ...[
              Text('Game Plan: ${_gamePlanData!['title']}',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Opponent: ${_gamePlanData!['opponent']}'),
              Text('Date: ${_gamePlanData!['compDate']}'),
              // ... any other game plan data
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Fire off your PDF generation, then show print
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Print PDF clicked!')),
                );
              },
              child: const Text('Print PDF'),
            ),
          ],
        ),
      ),
    );
  }
}
