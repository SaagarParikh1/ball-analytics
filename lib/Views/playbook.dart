// =============================================================================
// PLAYBOOK VIEW
// Main interface for managing offensive and defensive playbooks
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/Controllers/offensive_controller.dart';
import '/Controllers/defensive_controller.dart';
import '/Widgets/navigation/appnavbar.dart';
import '/Widgets/forms/add_a_play.dart';
import '/Widgets/forms/add_a_defensive_play.dart';
import '/Widgets/forms/add_a_component.dart';
import '/Widgets/forms/add_a_defensive_component.dart';

/// The main playbook management page of the application.
/// 
/// This view provides a comprehensive interface for managing both offensive and defensive
/// playbooks, including the ability to add, edit, and delete plays and components.
/// It uses separate controllers for offensive and defensive data management.
class PlaybookPage extends StatefulWidget {
  const PlaybookPage({Key? key}) : super(key: key);

  @override
  _PlaybookPageState createState() => _PlaybookPageState();
}

class _PlaybookPageState extends State<PlaybookPage> {
  /// Determines which view is active: true for offense, false for defense
  bool _isOffense = true;
  
  /// Tracks the state of the toggle buttons for switching between offense and defense
  List<bool> _selectedToggle = [true, false];

  /// Builds the toggle switch for switching between offensive and defensive views
  Widget _buildViewToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.blueGrey.shade50,
          ),
          child: ToggleButtons(
            borderRadius: BorderRadius.circular(12),
            constraints: const BoxConstraints(minHeight: 48, minWidth: 100),
            isSelected: _selectedToggle,
            color: Colors.black87,
            selectedColor: Colors.white,
            fillColor: Colors.blueAccent,
            borderColor: Colors.blueGrey.shade300,
            selectedBorderColor: Colors.blueAccent,
            onPressed: (index) {
              setState(() {
                for (int i = 0; i < _selectedToggle.length; i++) {
                  _selectedToggle[i] = i == index;
                }
                _isOffense = index == 0;
              });
            },
            children: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('Offense', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('Defense', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the action buttons for adding plays and components
  Widget _buildActionButtons(BuildContext context, bool isOffense) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => isOffense
                    ? AddPlayDialog()
                    : AddDefensivePlayDialog(),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF15415F),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text('Add ${isOffense ? "Offensive" : "Defensive"} Play'),
          ),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => isOffense
                    ? AddComponentDialog()
                    : AddDefensiveComponentDialog(),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text('Add ${isOffense ? "Offensive" : "Defensive"} Component'),
          ),
        ],
      ),
    );
  }

  /// Shows the edit dialog for a play
  void _showEditDialog(BuildContext context, dynamic play) {
    showDialog(
      context: context,
      builder: (ctx) => _isOffense
          ? AddPlayDialog()
          : AddDefensivePlayDialog(),
    );
  }

  /// Builds the offensive view with its data table and actions
  Widget _buildOffensiveView() {
    return ChangeNotifierProvider<OffensiveController>(
      create: (_) => OffensiveController()..fetchOffensiveData(),
      child: Consumer<OffensiveController>(
        builder: (context, controller, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                // Offensive Data Table
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 24,
                      horizontalMargin: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      columns: const [
                        DataColumn(label: Text('Personnel')),
                        DataColumn(label: Text('Formation')),
                        DataColumn(label: Text('Adjustment')),
                        DataColumn(label: Text('Shift')),
                        DataColumn(label: Text('Motion')),
                        DataColumn(label: Text('Run')),
                        DataColumn(label: Text('Protection')),
                        DataColumn(label: Text('Pass')),
                        DataColumn(label: Text('Special')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: controller.offense.isNotEmpty
                          ? controller.offense.map((play) {
                              return DataRow(
                                color: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  return states.contains(MaterialState.selected)
                                      ? Colors.blueAccent.withOpacity(0.2)
                                      : Colors.transparent;
                                }),
                                cells: [
                                  DataCell(Text(play?.personnel ?? '')),
                                  DataCell(Text(play?.formation ?? '')),
                                  DataCell(Text(play?.adjustment ?? '')),
                                  DataCell(Text(play?.shift ?? '')),
                                  DataCell(Text(play?.motion ?? '')),
                                  DataCell(Text(play?.run ?? '')),
                                  DataCell(Text(play?.protection ?? '')),
                                  DataCell(Text(play?.pass ?? '')),
                                  DataCell(Text(play?.special ?? '')),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit, color: Colors.blue),
                                          onPressed: () => _showEditDialog(context, play),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (ctx) => AlertDialog(
                                                title: const Text('Delete Play'),
                                                content: const Text('Are you sure you want to delete this play?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.of(ctx).pop(),
                                                    child: const Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () async {
                                                      await controller.deletePlay(play!.id!);
                                                      Navigator.of(ctx).pop();
                                                    },
                                                    child: const Text('Delete'),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }).toList()
                          : [],
                    ),
                  ),
                ),
                _buildActionButtons(context, true),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Builds the defensive view with its data table and actions
  Widget _buildDefensiveView() {
    return ChangeNotifierProvider<DefensiveController>(
      create: (_) => DefensiveController()..fetchDefensiveData(),
      child: Consumer<DefensiveController>(
        builder: (context, controller, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                // Defensive Data Table
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 24,
                      horizontalMargin: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      columns: const [
                        DataColumn(label: Text('Front')),
                        DataColumn(label: Text('Coverage')),
                        DataColumn(label: Text('Blitz')),
                        DataColumn(label: Text('Special')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: controller.defense.isNotEmpty
                          ? controller.defense.map((play) {
                              return DataRow(
                                color: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  return states.contains(MaterialState.selected)
                                      ? Colors.blueAccent.withOpacity(0.2)
                                      : Colors.transparent;
                                }),
                                cells: [
                                  DataCell(Text(play?.front ?? '')),
                                  DataCell(Text(play?.coverage ?? '')),
                                  DataCell(Text(play?.blitz ?? '')),
                                  DataCell(Text(play?.special ?? '')),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit, color: Colors.blue),
                                          onPressed: () => _showEditDialog(context, play),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (ctx) => AlertDialog(
                                                title: const Text('Delete Play'),
                                                content: const Text('Are you sure you want to delete this play?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.of(ctx).pop(),
                                                    child: const Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () async {
                                                      await controller.deletePlay(play!.id!);
                                                      Navigator.of(ctx).pop();
                                                    },
                                                    child: const Text('Delete'),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }).toList()
                          : [],
                    ),
                  ),
                ),
                _buildActionButtons(context, false),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppNavbar(),
          _buildViewToggle(),
          const SizedBox(height: 8),
          Expanded(
            child: _isOffense ? _buildOffensiveView() : _buildDefensiveView(),
          ),
        ],
      ),
    );
  }
}
