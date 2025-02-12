import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final VoidCallback onLoginPressed; // Callback for the login button

  const Navbar({Key? key, required this.onLoginPressed}) : super(key: key);

  // Helper method to generate navigation buttons with hover effects
  Widget buildNavButton(BuildContext context, String route, String title) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: TextButton(
        onPressed: () {
          Navigator.pushReplacementNamed(context, route);
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D3B66), Color(0xFF15415F)], // Modern gradient
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo container
          Row(
            children: [
              Image.asset(
                'logo.jpg', // Ensure the path is correct
                height: 50,
                width: 150,
                fit: BoxFit.contain,
              ),
            ],
          ),
          // Navigation tabs and Login button
          Row(
            children: [
              buildNavButton(context, '/', 'Home'),
              buildNavButton(context, '/download', 'Download'),
              buildNavButton(context, '/about', 'About'),
              buildNavButton(context, '/contact', 'Contact Us'),
              const SizedBox(width: 30),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: ElevatedButton(
                  onPressed: onLoginPressed, // Use the callback
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0xFF0D3B66),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 5,
                    shadowColor: Colors.black.withOpacity(0.2),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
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