// =============================================================================
// GAMEPLAN VIEW
// Main interface for managing practice plans and game plans
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:html' as html;
import '/Widgets/navigation/appnavbar.dart';
import '/Widgets/practice/buildoredit.dart';
import '/Widgets/practice/buildpractice.dart';
import '/Widgets/practice/buildgameplan.dart';

/// The main gameplan management page of the application.
/// 
/// This view provides a comprehensive interface for managing both practice plans
/// and game plans, including the ability to create, edit, and organize plays
/// for different situations and drills.
class GamePlanPage extends StatefulWidget {
  const GamePlanPage({Key? key}) : super(key: key);

  @override
  _GamePlanPageState createState() => _GamePlanPageState();
}

class _GamePlanPageState extends State<GamePlanPage> {
  /// Stores the current practice plan data
  Map<String, dynamic>? _practiceData;
  
  /// Stores the current game plan data
  Map<String, dynamic>? _gamePlanData;
  
  /// List of practice drills with their associated plays
  List<Map<String, dynamic>> _practiceDrills = [];
  
  /// List of game plan situations with their associated plays
  List<Map<String, dynamic>> _gamePlanSituations = [];
  
  /// Current search query for filtering plays
  String _searchQuery = '';
  
  /// Filtered list of plays based on search query
  List<Map<String, dynamic>> _filteredPlays = [];
  
  /// Tracks whether a play is being dragged
  bool _isDragging = false;
  
  /// Stores the currently dragged play data
  Map<String, dynamic>? _draggedPlay;

  @override
  void initState() {
    super.initState();
    // Show initial dialog after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBuildOrEditDialog();
    });
    
    // Initialize test data
    _initializeFakeData();
  }
  
  /// Initializes test data for development and testing
  void _initializeFakeData() {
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

  /// Shows the initial dialog for choosing between practice and game plan
  Future<void> _showBuildOrEditDialog() async {
    final result = await BuildOrEditDialog.show(context);

    switch (result) {
      case 'newPractice':
        await _showBuildPracticeDialog();
        break;
      case 'openPractice':
        _loadFakePractice();
        break;
      case 'newGamePlan':
        await _showBuildGamePlanDialog();
        break;
      case 'openGamePlan':
        _loadFakeGamePlan();
        break;
      default:
        // User closed without selection
        break;
    }

    setState(() {});
  }
  
  /// Loads sample practice data for testing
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
  
  /// Loads sample game plan data for testing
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

  /// Shows the dialog for creating or editing a practice plan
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

  /// Shows the dialog for creating or editing a game plan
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
  
  /// Filters plays based on the search query
  void _filterPlays(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredPlays = List.from(_filteredPlays);
      } else {
        _filteredPlays = _filteredPlays.where((play) {
          return play['name'].toString().toLowerCase().contains(query.toLowerCase()) ||
                 play['type'].toString().toLowerCase().contains(query.toLowerCase()) ||
                 play['formation'].toString().toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  /// Builds the search bar widget
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        onChanged: _filterPlays,
        decoration: InputDecoration(
          hintText: 'Search plays...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  /// Builds the play list widget
  Widget _buildPlayList() {
    return ListView.builder(
      itemCount: _filteredPlays.length,
      itemBuilder: (context, index) {
        final play = _filteredPlays[index];
        return Draggable<Map<String, dynamic>>(
          data: play,
          feedback: Material(
            elevation: 4.0,
            child: Container(
              width: 200,
              padding: const EdgeInsets.all(8.0),
              child: Text(play['name']),
            ),
          ),
          childWhenDragging: Container(),
          child: ListTile(
            title: Text(play['name']),
            subtitle: Text('${play['type']} - ${play['formation']}'),
            trailing: const Icon(Icons.drag_handle),
          ),
        );
      },
    );
  }

  /// Builds the practice plan view
  Widget _buildPracticeView() {
    if (_practiceData == null) return const SizedBox.shrink();

    return Column(
      children: [
        // Practice header
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _practiceData!['title'],
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text('Date: ${_practiceData!['date']}'),
              Text('Location: ${_practiceData!['location']}'),
              Text('Dress: ${_practiceData!['dress']}'),
              Text('Type: ${_practiceData!['type']}'),
            ],
          ),
        ),

        // Practice drills
        Expanded(
          child: ListView.builder(
            itemCount: _practiceDrills.length,
            itemBuilder: (context, index) {
              final drill = _practiceDrills[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ExpansionTile(
                  title: Text(drill['name']),
                  subtitle: Text('${drill['type']} - ${drill['tempo']}'),
                  children: [
                    DragTarget<Map<String, dynamic>>(
                      builder: (context, candidateData, rejectedData) {
                        return Container(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Plays (${drill['plays'].length})'),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8.0,
                                runSpacing: 8.0,
                                children: drill['plays'].map<Widget>((play) {
                                  return Chip(
                                    label: Text(play['name']),
                                    onDeleted: () {
                                      setState(() {
                                        drill['plays'].remove(play);
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        );
                      },
                      onWillAccept: (data) => true,
                      onAccept: (data) {
                        setState(() {
                          drill['plays'].add(data);
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Builds the game plan view
  Widget _buildGamePlanView() {
    if (_gamePlanData == null) return const SizedBox.shrink();

    return Column(
      children: [
        // Game plan header
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _gamePlanData!['title'],
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text('Opponent: ${_gamePlanData!['opponent']}'),
              Text('Date: ${_gamePlanData!['compDate']}'),
            ],
          ),
        ),

        // Game plan situations
        Expanded(
          child: ListView.builder(
            itemCount: _gamePlanSituations.length,
            itemBuilder: (context, index) {
              final situation = _gamePlanSituations[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ExpansionTile(
                  title: Text(situation['name']),
                  children: [
                    DragTarget<Map<String, dynamic>>(
                      builder: (context, candidateData, rejectedData) {
                        return Container(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Plays (${situation['plays'].length})'),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8.0,
                                runSpacing: 8.0,
                                children: situation['plays'].map<Widget>((play) {
                                  return Chip(
                                    label: Text(play['name']),
                                    onDeleted: () {
                                      setState(() {
                                        situation['plays'].remove(play);
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        );
                      },
                      onWillAccept: (data) => true,
                      onAccept: (data) {
                        setState(() {
                          situation['plays'].add(data);
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Navbar at the top (full width)
          const AppNavbar(),
          
          // Main content area
          Expanded(
            child: Row(
              children: [
                // Left side: Play list and search
                Container(
                  width: 350, // Increased width for better spacing
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(
                        color: Colors.grey.shade300,
                        width: 1.0,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      _buildSearchBar(),
                      Expanded(
                        child: _buildPlayList(),
                      ),
                    ],
                  ),
                ),

                // Right side: Practice or Game Plan view
                Expanded(
                  child: _practiceData != null
                      ? _buildPracticeView()
                      : _buildGamePlanView(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
