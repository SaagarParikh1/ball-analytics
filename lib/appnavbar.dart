import 'package:flutter/material.dart';

class AppNavbar extends StatelessWidget {
  const AppNavbar({Key? key}) : super(key: key);

  // A helper method to create navigation buttons
  // that pushReplacement to various routes.
  Widget buildNavButton(BuildContext context, String route, String title) {
    return TextButton(
      onPressed: () {
        // Navigate to the specified route
        Navigator.pushReplacementNamed(context, route);
      },
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.grey, // Text color
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Adjust padding, alignment, and decoration to match your style
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        // Example gradient
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 24, 114, 204),
            Color.fromARGB(255, 13, 73, 162)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo or Title Section
          Row(
            children: [
              // Provide a path to your image asset or remove if not needed
              Image.asset(
                'logo.jpg',
                height: 80,
                width: 200,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 30),
            ],
          ),

          // Navigation Buttons
          Row(
            children: [
              buildNavButton(context, '/myteam', 'My Team'),
              buildNavButton(context, '/playbook', 'Playbook'),
              buildNavButton(context, '/film', 'Film'),
              buildNavButton(context, '/analytics', 'Analytics'),
              buildNavButton(context, '/gameplan', 'Game Plan'),
              buildNavButton(context, '/account', 'Account'),
            ],
          ),
        ],
      ),
    );
  }
}
