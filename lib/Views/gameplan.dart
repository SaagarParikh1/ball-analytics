// gameplan.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:html' as html;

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
  
  // For practice drills
  List<Map<String, dynamic>> _practiceDrills = [];
  
  // For game plan situations
  List<Map<String, dynamic>> _gamePlanSituations = [];
  
  // For search functionality
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredPlays = [];
  
  // For drag and drop functionality
  bool _isDragging = false;
  Map<String, dynamic>? _draggedPlay;

  @override
  void initState() {
    super.initState();
    // Automatically show "Choose an Option" pop-up
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBuildOrEditDialog();
    });
    
    // Initialize fake data for testing
    _initializeFakeData();
  }
  
  void _initializeFakeData() {
    // Fake plays for testing
    _filteredPlays = List.generate(20, (index) {
      return {
        'id': 'play_$index',
        'name': 'Play ${index + 1}',
        'type': index % 2 == 0 ? 'Run' : 'Pass',
        'formation': 'Formation ${index % 5 + 1}',
        'description': 'This is a sample play description for testing purposes.',
      };
    });
  }

  Future<void> _showBuildOrEditDialog() async {
    final result = await BuildOrEditDialog.show(context);

    switch (result) {
      case 'newPractice':
        await _showBuildPracticeDialog();
        break;
      case 'openPractice':
        // For testing, we'll just create a fake practice
        _loadFakePractice();
        break;
      case 'newGamePlan':
        await _showBuildGamePlanDialog();
        break;
      case 'openGamePlan':
        // For testing, we'll just create a fake game plan
        _loadFakeGamePlan();
        break;
      default:
        // user closed without selection
        break;
    }

    setState(() {});
  }
  
  void _loadFakePractice() {
    setState(() {
      _practiceData = {
        'title': 'Sample Practice',
        'date': '2025-04-15',
        'location': 'Main Field',
        'dress': 'Full Pads',
        'type': 'Regular Season',
        'timePerPeriod': '10',
        'numOfPeriods': '12',
      };
      
      _practiceDrills = List.generate(5, (index) {
        return {
          'id': 'drill_$index',
          'name': 'Drill ${index + 1}',
          'type': ['Individual', 'Combo', 'Skelly', 'Team', 'ROA', 'Warm-Up'][index % 6],
          'tempo': ['Touch', 'Thud', 'Live'][index % 3],
          'numPeriods': (index + 1) * 2,
          'plays': [],
        };
      });
    });
  }
  
  void _loadFakeGamePlan() {
    setState(() {
      _gamePlanData = {
        'title': 'Sample Game Plan',
        'opponent': 'Rival High',
        'compDate': '2025-10-15',
      };
      
      _gamePlanSituations = [
        'Opening Plays',
        'Backed Up 1st and 10',
        '2nd and Short',
        '2nd and Medium',
        '2nd and Long',
        '3rd and Short',
        '3rd and Medium',
        '3rd and Long',
        'Red Zone',
        'Goal Line',
        '2-Point Plays',
        '4th and Short',
        '4th and Medium',
        '4th and Long',
      ].map((situation) {
        return {
          'id': 'situation_${_gamePlanSituations.length}',
          'name': situation,
          'plays': [],
        };
      }).toList();
    });
  }

  Future<void> _showBuildPracticeDialog() async {
    final data = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => const BuildPracticeDialog(),
    );
    if (data != null) {
      setState(() {
        _practiceData = data;
        
        // Extract drills from the data
        if (data.containsKey('drills')) {
          _practiceDrills = List<Map<String, dynamic>>.from(data['drills']);
        } else {
          // If no drills in data, create empty drills
          _practiceDrills = [];
        }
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
        
        // Extract situations from the data
        if (data.containsKey('situations')) {
          _gamePlanSituations = List<Map<String, dynamic>>.from(
            data['situations'].map((situation) {
              return {
                'id': 'situation_${_gamePlanSituations.length}',
                'name': situation,
                'plays': [],
              };
            })
          );
        } else {
          // If no situations in data, create empty situations
          _gamePlanSituations = [];
        }
      });
    }
  }
  
  void _filterPlays(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredPlays = List.generate(20, (index) {
          return {
            'id': 'play_$index',
            'name': 'Play ${index + 1}',
            'type': index % 2 == 0 ? 'Run' : 'Pass',
            'formation': 'Formation ${index % 5 + 1}',
            'description': 'This is a sample play description for testing purposes.',
          };
        });
      } else {
        _filteredPlays = List.generate(20, (index) {
          return {
            'id': 'play_$index',
            'name': 'Play ${index + 1}',
            'type': index % 2 == 0 ? 'Run' : 'Pass',
            'formation': 'Formation ${index % 5 + 1}',
            'description': 'This is a sample play description for testing purposes.',
          };
        }).where((play) => 
          (play['name'] as String).toLowerCase().contains(query.toLowerCase()) ||
          (play['type'] as String).toLowerCase().contains(query.toLowerCase()) ||
          (play['formation'] as String).toLowerCase().contains(query.toLowerCase())
        ).toList();
      }
    });
  }
  
  void _addPlayToDrill(String drillId, Map<String, dynamic> play) {
    setState(() {
      final drillIndex = _practiceDrills.indexWhere((drill) => drill['id'] == drillId);
      if (drillIndex != -1) {
        if (!_practiceDrills[drillIndex].containsKey('plays')) {
          _practiceDrills[drillIndex]['plays'] = [];
        }
        _practiceDrills[drillIndex]['plays'].add(play);
      }
    });
  }
  
  void _addPlayToSituation(String situationId, Map<String, dynamic> play) {
    setState(() {
      final situationIndex = _gamePlanSituations.indexWhere((situation) => situation['id'] == situationId);
      if (situationIndex != -1) {
        if (!_gamePlanSituations[situationIndex].containsKey('plays')) {
          _gamePlanSituations[situationIndex]['plays'] = [];
        }
        _gamePlanSituations[situationIndex]['plays'].add(play);
      }
    });
  }
  
  void _removePlayFromDrill(String drillId, int playIndex) {
    setState(() {
      final drillIndex = _practiceDrills.indexWhere((drill) => drill['id'] == drillId);
      if (drillIndex != -1 && _practiceDrills[drillIndex].containsKey('plays')) {
        _practiceDrills[drillIndex]['plays'].removeAt(playIndex);
      }
    });
  }
  
  void _removePlayFromSituation(String situationId, int playIndex) {
    setState(() {
      final situationIndex = _gamePlanSituations.indexWhere((situation) => situation['id'] == situationId);
      if (situationIndex != -1 && _gamePlanSituations[situationIndex].containsKey('plays')) {
        _gamePlanSituations[situationIndex]['plays'].removeAt(playIndex);
      }
    });
  }
  
  void _printPDF() {
    // In a real implementation, this would generate a PDF and open the print dialog
    // For now, we'll just show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Printing PDF...')),
    );
    
    // In a web environment, we could use dart:html to trigger the browser's print dialog
    // html.window.print();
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
    return Container(
      height: MediaQuery.of(context).size.height - 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Search Plays',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // Search text field
          TextField(
            decoration: const InputDecoration(
              labelText: 'Search for plays...',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: _filterPlays,
          ),
          const SizedBox(height: 10),
          const Text(
            'Available Plays',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: ListView.builder(
                itemCount: _filteredPlays.length,
                itemBuilder: (ctx, i) {
                  final play = _filteredPlays[i];
                  return Draggable<Map<String, dynamic>>(
                    data: play,
                    feedback: Material(
                      elevation: 4,
                      child: Container(
                        width: 200,
                        padding: const EdgeInsets.all(8),
                        color: Colors.blue.withOpacity(0.7),
                        child: Text(
                          play['name'],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    childWhenDragging: Container(),
                    child: Card(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: ListTile(
                        title: Text(play['name']),
                        subtitle: Text('${play['type']} - ${play['formation']}'),
                        trailing: const Icon(Icons.drag_handle),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPdfPreview() {
    return Container(
      height: MediaQuery.of(context).size.height - 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (_practiceData != null)
                Text(
                  'Practice: ${_practiceData!['title']}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                )
              else if (_gamePlanData != null)
                Text(
                  'Game Plan: ${_gamePlanData!['title']}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ElevatedButton.icon(
                onPressed: _printPDF,
                icon: const Icon(Icons.print),
                label: const Text('Print PDF'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF15415F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_practiceData != null) ...[
            _buildPracticePreview(),
          ] else if (_gamePlanData != null) ...[
            _buildGamePlanPreview(),
          ],
        ],
      ),
    );
  }
  
  Widget _buildPracticePreview() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Practice details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Date', _practiceData!['date']),
                  _buildInfoRow('Location', _practiceData!['location']),
                  _buildInfoRow('Dress', _practiceData!['dress']),
                  _buildInfoRow('Type', _practiceData!['type']),
                  _buildInfoRow('Time per Period', '${_practiceData!['timePerPeriod']} minutes'),
                  _buildInfoRow('Number of Periods', _practiceData!['numOfPeriods']),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // Practice schedule
            const Text(
              'Practice Schedule',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Drills
            ..._practiceDrills.map((drill) => _buildDrillCard(drill)).toList(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildGamePlanPreview() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Game plan details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Opponent', _gamePlanData!['opponent']),
                  _buildInfoRow('Competition Date', _gamePlanData!['compDate']),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // Game plan situations
            const Text(
              'Game Plan Situations',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Situations
            ..._gamePlanSituations.map((situation) => _buildSituationCard(situation)).toList(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDrillCard(Map<String, dynamic> drill) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF15415F),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  drill['name'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '${drill['type']} - ${drill['tempo']} (${drill['numPeriods']} periods)',
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: DragTarget<Map<String, dynamic>>(
              builder: (context, candidateData, rejectedData) {
                return Container(
                  constraints: const BoxConstraints(minHeight: 100),
                  decoration: BoxDecoration(
                    color: candidateData.isNotEmpty
                        ? Colors.blue.withOpacity(0.1)
                        : Colors.grey[50],
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: candidateData.isNotEmpty
                          ? Colors.blue
                          : Colors.grey[300]!,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (drill['plays'] == null || drill['plays'].isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'Drag and drop plays here',
                              style: TextStyle(
                                color: Colors.grey,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        )
                      else
                        ...drill['plays'].asMap().entries.map((entry) {
                          final index = entry.key;
                          final play = entry.value;
                          return ListTile(
                            title: Text(play['name']),
                            subtitle: Text('${play['type']} - ${play['formation']}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _removePlayFromDrill(drill['id'], index),
                            ),
                          );
                        }).toList(),
                    ],
                  ),
                );
              },
              onWillAccept: (data) => true,
              onAccept: (data) {
                _addPlayToDrill(drill['id'], data);
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSituationCard(Map<String, dynamic> situation) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF15415F),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
            ),
            child: Text(
              situation['name'],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: DragTarget<Map<String, dynamic>>(
              builder: (context, candidateData, rejectedData) {
                return Container(
                  constraints: const BoxConstraints(minHeight: 100),
                  decoration: BoxDecoration(
                    color: candidateData.isNotEmpty
                        ? Colors.blue.withOpacity(0.1)
                        : Colors.grey[50],
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: candidateData.isNotEmpty
                          ? Colors.blue
                          : Colors.grey[300]!,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (situation['plays'] == null || situation['plays'].isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'Drag and drop plays here',
                              style: TextStyle(
                                color: Colors.grey,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        )
                      else
                        ...situation['plays'].asMap().entries.map((entry) {
                          final index = entry.key;
                          final play = entry.value;
                          return ListTile(
                            title: Text(play['name']),
                            subtitle: Text('${play['type']} - ${play['formation']}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _removePlayFromSituation(situation['id'], index),
                            ),
                          );
                        }).toList(),
                    ],
                  ),
                );
              },
              onWillAccept: (data) => true,
              onAccept: (data) {
                _addPlayToSituation(situation['id'], data);
              },
            ),
          ),
        ],
      ),
    );
  }
}
