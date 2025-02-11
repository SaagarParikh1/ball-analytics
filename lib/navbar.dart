import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final VoidCallback onLoginPressed; // Add a callback for the login button

  const Navbar({Key? key, required this.onLoginPressed}) : super(key: key);

  // Helper method to generate navigation buttons
  Widget buildNavButton(BuildContext context, String route, String title) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, route);
      },
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color.fromARGB(255, 24, 114, 204), Color.fromARGB(255, 13, 73, 162)], // Modern gradient
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo container
          Row(
            children: [
              Image.asset(
                'logo.jpg', // Correct the path here
                height: 100,
                width: 250,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 30),
            ],
          ),
          // Navigation tabs and Login button
          Row(
            children: [
              buildNavButton(context, '/', 'Home'),
              buildNavButton(context, '/download', 'Download'),
              buildNavButton(context, '/about', 'About'),
              buildNavButton(context, '/contact', 'Contact Us'),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: onLoginPressed, // Use the callback
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 15),
                ),
                child: const Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
