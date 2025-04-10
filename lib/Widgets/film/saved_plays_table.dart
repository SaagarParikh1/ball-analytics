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
      return const Text('No plays saved yet.');
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Play#')),
          DataColumn(label: Text('Drive')),
          DataColumn(label: Text('Quarter')),
          DataColumn(label: Text('Down')),
          DataColumn(label: Text('Distance')),
          DataColumn(label: Text('Result')),
          DataColumn(label: Text('Personnel')),
          DataColumn(label: Text('Formation')),
          DataColumn(label: Text('Scheme')),
        ],
        rows: controller.plays.map((GameData gd) {
          return DataRow(
            cells: [
              DataCell(Text(gd.playNumber?.toString() ?? '')),
              DataCell(Text(gd.driveNumber?.toString() ?? '')),
              DataCell(Text(gd.quarter?.toString() ?? '')),
              DataCell(Text(gd.down?.toString() ?? '')),
              DataCell(Text(gd.distance?.toString() ?? '')),
              DataCell(Text(gd.result ?? '')),
              DataCell(Text(gd.personnel ?? '')),
              DataCell(Text(gd.formation ?? '')),
              DataCell(Text(gd.scheme ?? '')),
            ],
          );
        }).toList(),
      ),
    );
  }
} 