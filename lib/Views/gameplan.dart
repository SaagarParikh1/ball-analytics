// =============================================================================
// GAMEPLAN VIEW (IMPROVED UI)
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:html' as html;
import '/Widgets/navigation/appnavbar.dart';
import '/Widgets/practice/buildoredit.dart';
import '/Widgets/practice/buildpractice.dart';
import '/Widgets/practice/buildgameplan.dart';

class GamePlanPage extends StatefulWidget {
  const GamePlanPage({Key? key}) : super(key: key);

  @override
  _GamePlanPageState createState() => _GamePlanPageState();
}

class _GamePlanPageState extends State<GamePlanPage> {
  Map<String, dynamic>? _practiceData;
  Map<String, dynamic>? _gamePlanData;
  List<Map<String, dynamic>> _practiceDrills = [];
  List<Map<String, dynamic>> _gamePlanSituations = [];
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredPlays = [];
  bool _isDragging = false;
  Map<String, dynamic>? _draggedPlay;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBuildOrEditDialog();
    });
    _initializeFakeData();
  }

  void _initializeFakeData() {
    _filteredPlays = List.generate(20, (index) {
      return {
        'id': 'play_$index',
        'name': 'Play ${index + 1}',
        'type': index % 2 == 0 ? 'Run' : 'Pass',
        'formation': 'Formation ${index % 5 + 1}',
        'description': 'Sample description.',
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
        _loadFakePractice();
        break;
      case 'newGamePlan':
        await _showBuildGamePlanDialog();
        break;
      case 'openGamePlan':
        _loadFakeGamePlan();
        break;
      default:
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
        'Opening Plays', 'Backed Up 1st and 10', '2nd and Short',
        '2nd and Medium', '2nd and Long', '3rd and Short', '3rd and Medium',
        '3rd and Long', 'Red Zone', 'Goal Line', '2-Point Plays',
        '4th and Short', '4th and Medium', '4th and Long',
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
        _practiceDrills = List<Map<String, dynamic>>.from(data['drills'] ?? []);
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
        _gamePlanSituations = List<Map<String, dynamic>>.from(
          data['situations']?.map((situation) => {
            'id': 'situation_${_gamePlanSituations.length}',
            'name': situation,
            'plays': [],
          }) ?? []
        );
      });
    }
  }

  void _filterPlays(String query) {
    setState(() {
      _searchQuery = query;
      _filteredPlays = _filteredPlays.where((play) {
        return play['name'].toLowerCase().contains(query.toLowerCase()) ||
               play['type'].toLowerCase().contains(query.toLowerCase()) ||
               play['formation'].toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextField(
        onChanged: _filterPlays,
        decoration: InputDecoration(
          hintText: 'Search plays...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
    );
  }

  Widget _buildPlayList() {
    return ListView.separated(
      itemCount: _filteredPlays.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final play = _filteredPlays[index];
        return Draggable<Map<String, dynamic>>(
          data: play,
          feedback: Material(
            color: Colors.transparent,
            child: Chip(
              label: Text(play['name']),
              backgroundColor: Colors.blue.shade200,
            ),
          ),
          childWhenDragging: Opacity(
            opacity: 0.5,
            child: ListTile(
              title: Text(play['name']),
              subtitle: Text('${play['type']} - ${play['formation']}'),
            ),
          ),
          child: ListTile(
            title: Text(play['name']),
            subtitle: Text('${play['type']} - ${play['formation']}'),
            trailing: const Icon(Icons.drag_indicator),
          ),
        );
      },
    );
  }

  Widget _buildContentArea() {
    if (_practiceData != null) {
      return _buildPracticeView();
    } else if (_gamePlanData != null) {
      return _buildGamePlanView();
    } else {
      return const Center(child: Text('No plan loaded.'));
    }
  }

  Widget _buildPracticeView() {
    // Simplified version to match improved layout
    return Center(child: Text('Practice View - Coming Soon'));
  }

  Widget _buildGamePlanView() {
    return Center(child: Text('Game Plan View - Coming Soon'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          const AppNavbar(),
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 350,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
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
                      Expanded(child: _buildPlayList()),
                    ],
                  ),
                ),
                Expanded(child: _buildContentArea()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
