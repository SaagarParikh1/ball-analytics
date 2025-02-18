// My Team View: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT NECESSARY PACKAGES, FILES, OR WIDGETS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import 'package:flutter/material.dart';   // Imports Flutter Package Material
import '/models/team_data.dart';          // Imports Team Data Logic Model for MyTeamPage
import '/models/opponent_data.dart';      // Imports Opponent Data Logic for MyTeamPage
import '/models/schedule_data.dart';      // Imports Schedule Data Logic for MyTeamPage
import '/Widgets/appnavbar.dart';         // Custom Navigation Bar (Application Views)
/// ---------------------------------------------------------------------------------------------
// +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE THE PAGE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
class MyTeamPage extends StatefulWidget { // A widget that provides a UI for creating a new team.
  const MyTeamPage({Key? key}) : super(key: key);

  @override
  _MyTeamPageState createState() => _MyTeamPageState();
}
/// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. SET UP FUNCTIONS THAT LINK DATA ON UI TO MODEL FILES AND SUPABASE =-=-=-=-=-=-=-=-=-=-=-=-=
class _MyTeamPageState extends State<MyTeamPage> {
  final _formKey = GlobalKey<FormState>();

// 3.1 Define Variables
  final TextEditingController _teamNameController = TextEditingController(); // Controller for the input fields.
  final TextEditingController _teamLocationController = TextEditingController(); // Controller for the input fields.
// 3.2 Supabase Interaction
  final TeamDataService _teamDataService = TeamDataService(); // Instance of our service to interact with Supabase.
// 3.3 Create Logic Functions 
  Future<void> _submitTeamData() async { // Validates and submits the form, then creates a new team using Supabase.
    if (_formKey.currentState!.validate()) {
      // Create a new TeamData instance from form values.
      final teamData = TeamData(
        teamName: _teamNameController.text,
        teamLocation: _teamLocationController.text,
      );

      try {
        // Create a new team row in Supabase.
        await _teamDataService.createTeam(teamData);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Team created successfully!')),
        );
        // Optionally, clear the form.
        _teamNameController.clear();
        _teamLocationController.clear();
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating team: $error')),
        );
      }
    }
  }
// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 4. BUILD OUT USER INTERFACE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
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
/// ----------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// My Team View: END