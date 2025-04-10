// navbar.dart (FOLDER LOCATION)
// Navigation Bar Widget: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/material.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. NAVIGATION BAR WIDGET =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// A responsive navigation bar widget that appears at the top of the application
class Navbar extends StatelessWidget {
  /// Callback function to be executed when the login button is pressed
  final VoidCallback onLoginPressed;

  /// Creates a new instance of [Navbar]
  /// 
  /// [onLoginPressed] Callback function for the login button
  const Navbar({super.key, required this.onLoginPressed});

  /// Creates a navigation button with hover effects
  /// 
  /// [context] The build context
  /// [route] The route to navigate to when pressed
  /// [title] The text to display on the button
  Widget _buildNavButton(BuildContext context, String route, String title) {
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
        color: const Color.fromARGB(255, 16, 50, 73),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Logo Section
          Row(
            children: [
              Image.asset(
                'logo.jpg',
                height: 60,
                fit: BoxFit.contain,
              ),
            ],
          ),
          /// Navigation Links Section
          Row(
            children: [
              _buildNavButton(context, '/', 'Home'),
              _buildNavButton(context, '/download', 'Download'),
              _buildNavButton(context, '/about', 'About'),
              _buildNavButton(context, '/contact', 'Contact Us'),
              const SizedBox(width: 30),
              /// Login Button
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: ElevatedButton(
                  onPressed: onLoginPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0D3B66),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 5,
                    shadowColor: Colors.black.withOpacity(0.3),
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
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Navigation Bar Widget: END