// My Team View: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT NECESSARY PACKAGES, FILES, OR WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import 'package:flutter/material.dart'; // Imports Flutter Package Material
import '/models/team_data.dart'; // Imports Team Data Logic Model for MyTeamPage
import '/models/opponent_data.dart'; // Imports Opponent Data Logic for MyTeamPage
import '/models/schedule_data.dart'; // Imports Schedule Data Logic for MyTeamPage
import '/Widgets/appnavbar.dart'; // Custom Navigation Bar (Application Views)
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. INITIALIZE THE PAGE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
class MyTeamPage extends StatefulWidget { // A widget that provides a UI for creating a new team.
  const MyTeamPage({Key? key}) : super(key: key);

  @override
  _MyTeamPageState createState() => _MyTeamPageState();
}
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. BUILD OUT USER INTERFACE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class _MyTeamPageState extends State<MyTeamPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) { // Begin Building UI of Page
    return Scaffold( // return scaffold
      body: SingleChildScrollView( // Allows Scrolling
        child: Column(
          children: [
            const AppNavbar(), // Creates Our Custom Navigation Bar On the Page (make sure import appnavbar.dart is used)
           Padding(
              padding: const EdgeInsets.all(20.0), // Build the UI of the page starting here!
              child: Center( // Creates a child in the padding (center puts it in center)
                child: Text( // Puts Text on Page
                  'My Team Page', // Example Text
                  style: TextStyle( // Styles Text
                    fontSize: 24, // Text Font Size
                    color: Colors.black87, //Text Color
                  ),
                ),
              ),
            ),
          ], // NOTE: AS you can see everything is seeded within each other, and then entire widget build is within that class: _MyTeamPageState
        ),
      ),
    );
  }
}
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// My Team View: END