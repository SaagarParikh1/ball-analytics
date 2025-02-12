import 'package:flutter/material.dart';
// Import your custom AppNavbar
import 'appnavbar.dart';

class MyTeamPage extends StatelessWidget {
  const MyTeamPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // We won't use the default AppBar, since we're including the AppNavbar at the top
      body: SingleChildScrollView(
        child: Column(
          children: [
            // The custom app navbar at the top
            const AppNavbar(),

            // Main content for the "My Team" page
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Text(
                  'My Team Page',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
