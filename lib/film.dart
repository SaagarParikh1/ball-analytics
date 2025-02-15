import 'package:flutter/material.dart';

class FilmPage extends StatefulWidget {
  @override
  _FilmPageState createState() => _FilmPageState();
}

class _FilmPageState extends State<FilmPage> {
  // Game Data variables
  int playNumber = 1;
  String selectedQuarter = "Q1";
  int drive = 1;
  int yardLine = 50;
  String selectedHash = "M"; // Options: L, LM, M, RM, R
  int down = 1;
  int distance = 10;
  bool flag = false;
  String result = "";

  // Offensive & Defensive data selections (for example purposes)
  String offensivePlay = "";
  String defensivePlay = "";
  List<String> offensiveQuickButtons = [];
  List<String> defensiveQuickButtons = [];

  // Recorded plays storage
  List<Map<String, dynamic>> recordedPlays = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Film Analyzer"),
      ),
      body: Column(
        children: [
          // -- Game Data Input Section --
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                // Quarter selection (only update when changed)
                DropdownButton<String>(
                  value: selectedQuarter,
                  items: ["Q1", "Q2", "Q3", "Q4"].map((q) {
                    return DropdownMenuItem(value: q, child: Text(q));
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedQuarter = newValue!;
                    });
                  },
                ),
                // Drive counter (as an example)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Drive: $drive"),
                    IconButton(
                      icon: Icon(Icons.arrow_upward),
                      onPressed: () {
                        setState(() {
                          drive++;
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_downward),
                      onPressed: () {
                        setState(() {
                          if (drive > 1) drive--;
                        });
                      },
                    ),
                  ],
                ),
                // Yard-Line counter with +/- buttons
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Yard-Line: $yardLine"),
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          yardLine--;
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          yardLine++;
                        });
                      },
                    ),
                  ],
                ),
                // Hash selection buttons
                Wrap(
                  spacing: 5,
                  children: ["L", "LM", "M", "RM", "R"].map((hash) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedHash == hash ? Colors.blue : null,
                      ),
                      onPressed: () {
                        setState(() {
                          selectedHash = hash;
                        });
                      },
                      child: Text(hash),
                    );
                  }).toList(),
                ),
                // Down selection
                Wrap(
                  spacing: 5,
                  children: [1, 2, 3, 4].map((d) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: down == d ? Colors.blue : null,
                      ),
                      onPressed: () {
                        setState(() {
                          down = d;
                        });
                      },
                      child: Text("$d"),
                    );
                  }).toList(),
                ),
                // Distance selection buttons (1-15)
                Wrap(
                  spacing: 3,
                  children: List.generate(15, (index) => index + 1).map((d) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: distance == d ? Colors.blue : null,
                      ),
                      onPressed: () {
                        setState(() {
                          distance = d;
                        });
                      },
                      child: Text("$d"),
                    );
                  }).toList(),
                ),
                // Result selection (example: Interception, Fumble, etc.)
                Wrap(
                  spacing: 5,
                  children: ["Interception", "Fumble", "Touchdown", "Sack", "FirstDown"]
                      .map((res) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: result == res ? Colors.blue : null,
                      ),
                      onPressed: () {
                        setState(() {
                          result = res;
                        });
                      },
                      child: Text(res),
                    );
                  }).toList(),
                ),
                // Add more game data inputs as needed...
              ],
            ),
          ),
          Divider(),

          // -- Offensive & Defensive Data Sections --
          Expanded(
            child: Row(
              children: [
                Expanded(child: buildOffensiveDataSection()),
                VerticalDivider(),
                Expanded(child: buildDefensiveDataSection()),
              ],
            ),
          ),

          // -- Quick Play Buttons --
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Wrap(
              spacing: 5,
              children: [
                ...offensiveQuickButtons.map((play) => ElevatedButton(
                      onPressed: () {
                        setState(() {
                          offensivePlay = play;
                        });
                      },
                      child: Text(play),
                    )),
                ...defensiveQuickButtons.map((play) => ElevatedButton(
                      onPressed: () {
                        setState(() {
                          defensivePlay = play;
                        });
                      },
                      child: Text(play),
                    )),
              ],
            ),
          ),

          // -- Record Play Button --
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: recordCurrentPlay,
              child: Text("Record Play"),
            ),
          ),

          // -- Data Table (Excel-like view) --
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                columns: [
                  DataColumn(label: Text("Play #")),
                  DataColumn(label: Text("Quarter")),
                  DataColumn(label: Text("Drive")),
                  DataColumn(label: Text("Yard-Line")),
                  DataColumn(label: Text("Down")),
                  DataColumn(label: Text("Distance")),
                  DataColumn(label: Text("Result")),
                  DataColumn(label: Text("Actions")),
                ],
                rows: recordedPlays.map((play) {
                  return DataRow(cells: [
                    DataCell(Text(play["playNumber"].toString())),
                    DataCell(Text(play["quarter"])),
                    DataCell(Text(play["drive"].toString())),
                    DataCell(Text(play["yardLine"].toString())),
                    DataCell(Text(play["down"].toString())),
                    DataCell(Text(play["distance"].toString())),
                    DataCell(Text(play["result"])),
                    DataCell(Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            // Implement edit logic (e.g., open a dialog with current data)
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              recordedPlays.remove(play);
                            });
                          },
                        ),
                      ],
                    )),
                  ]);
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the offensive data input section.
  Widget buildOffensiveDataSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Offensive Data", style: TextStyle(fontWeight: FontWeight.bold)),
        // Example: Personnel selection buttons
        Wrap(
          spacing: 5,
          children: ["Personnel1", "Personnel2", "Personnel3"].map((option) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: offensivePlay == option ? Colors.blue : null,
              ),
              onPressed: () {
                setState(() {
                  offensivePlay = option;
                  // Optionally add to quick access if not already there.
                  if (!offensiveQuickButtons.contains(option)) {
                    offensiveQuickButtons.add(option);
                  }
                });
              },
              child: Text(option),
            );
          }).toList(),
        ),
        // Add additional widgets for Formation, Adjustment, etc.
      ],
    );
  }

  /// Builds the defensive data input section.
  Widget buildDefensiveDataSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Defensive Data", style: TextStyle(fontWeight: FontWeight.bold)),
        // Example: Scheme selection buttons
        Wrap(
          spacing: 5,
          children: ["Zone", "Man", "Hybrid"].map((option) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: defensivePlay == option ? Colors.blue : null,
              ),
              onPressed: () {
                setState(() {
                  defensivePlay = option;
                  // Optionally add to quick access if not already there.
                  if (!defensiveQuickButtons.contains(option)) {
                    defensiveQuickButtons.add(option);
                  }
                });
              },
              child: Text(option),
            );
          }).toList(),
        ),
        // Add additional widgets for Front, Box, Blitz/Pressure, etc.
      ],
    );
  }

  /// Combines all current data into a play record and adds it to the table.
  void recordCurrentPlay() {
    Map<String, dynamic> playData = {
      "playNumber": playNumber,
      "quarter": selectedQuarter,
      "drive": drive,
      "yardLine": yardLine,
      "down": down,
      "distance": distance,
      "result": result,
      // You can also include offensive and defensive plays, plus any additional data.
      "offensivePlay": offensivePlay,
      "defensivePlay": defensivePlay,
    };

    setState(() {
      recordedPlays.add(playData);
      playNumber++; // Increment for the next play.
      // Optionally reset certain fields if needed.
    });
  }
}
