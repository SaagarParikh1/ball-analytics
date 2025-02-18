// Film View: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT NECESSARY PACKAGES, FILES, OR WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import 'package:flutter/material.dart';   // Imports Flutter Package Material
import '/Widgets/appnavbar.dart';         // Custom Navigation Bar (Application Views)
import '/models/offensive_data.dart';     // Imports Offensive Data Logic for FilmPage
import '/models/defensive_data.dart';     // Imports Defensive Data Logic for FilmPage
import '/models/game_data.dart';          // Imports Team Data Logic Model for FilmPage
/// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. INITIALIZE THE PAGE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
class FilmPage extends StatelessWidget {
  const FilmPage({super.key});
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. SET UP FUNCTIONS THAT LINK DATA ON UI TO MODEL FILES AND SUPABASE =-=-=-=-=-=-=-=-=-=-=-=-=
  Widget _buildGameDataSection() {
    return _buildSection(
      title: 'Game Data',
      children: [
        _buildTextField('Play # (int)'),
        _buildRadioButtonGroup('Quarter', ['1', '2', '3', '4']),
        _buildTextField('Drive # (int)'),
        _buildCheckboxGroup('Yardline', List.generate(10, (index) => '$index')),
        _buildRadioButtonGroup('Hash', ['L', 'LM', 'M', 'RM', 'R']),
        _buildRadioButtonGroup('Down', ['1', '2', '3', '4']),
        _buildCheckboxGroup('Distance', List.generate(15, (index) => '${index + 1}')),
        _buildTextField('Complete', isCheckbox: true),
        _buildDropdown('Result', ['Success', 'Failure']),
        _buildTextField('Flag', isCheckbox: true),
      ],
    );
  }

  Widget _buildOffenseDataSection() {
    return _buildSection(
      title: 'Offense Data',
      children: [
        _buildSearchField('Personnel'),
        _buildSearchField('Formation'),
        _buildSearchField('Adjustment'),
        _buildSearchField('Shift'),
        _buildSearchField('Motion'),
        _buildSearchField('Run'),
        _buildSearchField('Protection'),
        _buildSearchField('Pass'),
        _buildSearchField('Special'),
      ],
    );
  }

  Widget _buildDefenseDataSection() {
    return _buildSection(
      title: 'Defense Data',
      children: [
        _buildSearchField('Scheme'),
        _buildSearchField('Box'),
        _buildSearchField('Front'),
        _buildSearchField('Front Family'),
        _buildSearchField('Stunt'),
        _buildSearchField('Blitz'),
        _buildSearchField('Coverage'),
        _buildSearchField('Special'),
      ],
    );
  }

  Widget _buildSection({required String title, required List<Widget> children}) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF15415F),
              ),
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, {bool isCheckbox = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildRadioButtonGroup(String label, List<String> options) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF15415F))),
          Wrap(
            spacing: 8,
            children: options.map((option) {
              return ChoiceChip(
                label: Text(option, style: const TextStyle(color: Colors.white)),
                selected: false,
                backgroundColor: const Color(0xFF15415F),
                selectedColor: Colors.blueAccent,
                onSelected: (selected) {},
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxGroup(String label, List<String> options) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF15415F))),
          Wrap(
            spacing: 8,
            children: options.map((option) {
              return FilterChip(
                label: Text(option, style: const TextStyle(color: Colors.white)),
                selected: false,
                backgroundColor: const Color(0xFF15415F),
                selectedColor: Colors.blueAccent,
                onSelected: (value) {},
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> options) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        items: options.map((option) => DropdownMenuItem(value: option, child: Text(option))).toList(),
        onChanged: (value) {},
      ),
    );
  }

  Widget _buildSearchField(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'Search $label',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF15415F),
              foregroundColor: Colors.white, // White text color
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {},
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 4. BUILD OUT USER INTERFACE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppNavbar(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Film Analyzer',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildGameDataSection()),
                      const SizedBox(width: 20),
                      Expanded(child: _buildOffenseDataSection()),
                      const SizedBox(width: 20),
                      Expanded(child: _buildDefenseDataSection()),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF15415F),
                        foregroundColor: Colors.white, // White text color
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text('Submit'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
/// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// Film View: END