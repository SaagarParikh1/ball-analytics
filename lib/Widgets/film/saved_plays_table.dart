import 'package:flutter/material.dart';
import '/Controllers/film_controller.dart';
import '/Models/game_data.dart';

class SavedPlaysTable extends StatelessWidget {
  final FilmController controller;

  const SavedPlaysTable({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (controller.plays.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'No plays saved yet.',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(Colors.grey[100]),
          columns: const [
            DataColumn(label: Text('Play#')),
            DataColumn(label: Text('Drive')),
            DataColumn(label: Text('Quarter')),
            DataColumn(label: Text('Down')),
            DataColumn(label: Text('Distance')),
            DataColumn(label: Text('Personnel')),
            DataColumn(label: Text('Formation')),
            DataColumn(label: Text('Scheme')),
            DataColumn(label: Text('Actions')),
          ],
          rows: controller.plays.map((GameData gd) {
            return DataRow(
              cells: [
                DataCell(Text(gd.playNumber?.toString() ?? '')),
                DataCell(Text(gd.drive?.toString() ?? '')),
                DataCell(Text(gd.quarter?.toString() ?? '')),
                DataCell(Text(gd.down?.toString() ?? '')),
                DataCell(Text(gd.distance?.toString() ?? '')),
                DataCell(Text(gd.personnel ?? '')),
                DataCell(Text(gd.formation ?? '')),
                DataCell(Text(gd.scheme ?? '')),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => controller.editPlay(gd),
                        tooltip: 'Edit Play',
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
                                  onPressed: () {
                                    controller.deletePlay(gd.id!);
                                    Navigator.of(ctx).pop();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: const Text('Delete'),
                                ),
                              ],
                            ),
                          );
                        },
                        tooltip: 'Delete Play',
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
} 