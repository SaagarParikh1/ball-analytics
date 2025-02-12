import 'package:flutter/material.dart';
import 'appnavbar.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({Key? key}) : super(key: key);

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
                  'Data Analytics Page',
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
