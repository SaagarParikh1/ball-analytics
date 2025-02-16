import 'package:flutter/material.dart';
// The login dialog if you want to show it from anywhere
// The custom navbar
import '/Widgets/appnavbar.dart';
class MyTeamPage extends StatefulWidget {
  const MyTeamPage({super.key});


  @override
  // ignore: library_private_types_in_public_api
  _MyTeamPageState createState() => _MyTeamPageState();
}

class _MyTeamPageState extends State<MyTeamPage> {
  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _opponentNameController = TextEditingController();
  final List<String> _opponents = [];
  final List<String> _schedule = [];

  void _addOpponent() {
    if (_opponentNameController.text.isNotEmpty) {
      setState(() {
        _opponents.add(_opponentNameController.text);
        _opponentNameController.clear();
      });
    }
  }

  void _addToSchedule(String opponent) {
    setState(() {
      _schedule.add(opponent);
      _opponents.remove(opponent);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Custom App Navbar
            const AppNavbar(),

            // Page Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              color: const Color(0xFF15415F),
              child: const Center(
                child: Text(
                  "Manage Your Team",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // Team Info Section
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInputField("Team Name", _teamNameController),
                  _buildInputField("Location", _locationController),
                  _buildInputField("Year", _yearController),
                ],
              ),
            ),

            // Opponent Creation Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Create Opponent",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _opponentNameController,
                          decoration: _inputDecoration("Opponent Name"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _addOpponent,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF15415F),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 15),
                        ),
                        child: const Text("Add"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Opponents List
            _buildSection("Available Opponents", _opponents, _addToSchedule),

            // Game Schedule List
            _buildSection("Game Schedule", _schedule, null),
          ],
        ),
      ),
    );
  }

  /// Reusable method for input fields
  Widget _buildInputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        decoration: _inputDecoration(label),
      ),
    );
  }

  /// Common Input Decoration
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      labelText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: Colors.black),
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }

  /// Reusable method to build opponent & schedule lists
  Widget _buildSection(String title, List<String> items, Function(String)? onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF15415F)),
              borderRadius: BorderRadius.circular(8.0),
            ),
            padding: const EdgeInsets.all(10),
            child: Column(
              children: items.isEmpty
                  ? [const Text("No items available")]
                  : items
                      .map(
                        (item) => ListTile(
                          title: Text(item),
                          trailing: onTap != null
                              ? IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () => onTap(item),
                                )
                              : null,
                        ),
                      )
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
