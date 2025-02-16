import 'package:flutter/material.dart';
// The login dialog if you want to show it from anywhere
import '/Widgets/login_popup.dart';
// The custom navbar
import '/Widgets/navbar.dart';
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Again, use SingleChildScrollView for smaller screens
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Reusable Navbar
            Navbar(onLoginPressed: () => showLoginDialog(context)),
            // Main content area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 180, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    "Contact Us",
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Email
                  const Text(
                    "Email",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "• management@ball-analytics.com",
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 30),

                  // Phone
                  const Text(
                    "Phone",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "• (317)-674-2352",
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 30),

                  // Address
                  const Text(
                    "Address",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "• (Changing Locations, Will Update Soon)",
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 30),

                  // Social Media
                  const Text(
                    "Social Media",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text("• X (Formerly Twitter):", style: TextStyle(fontSize: 18)),
                  const Text("• Instagram:", style: TextStyle(fontSize: 18)),
                  const Text("• Facebook:", style: TextStyle(fontSize: 18)),
                  const Text("• Threads:", style: TextStyle(fontSize: 18)),
                  const Text("• LinkedIn:", style: TextStyle(fontSize: 18)),
                  const SizedBox(height: 30),

                  // Join the Team
                  const Text(
                    "Join the Team",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "• management@ball-analytics.com",
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 30),

                  // Feature Suggestions
                  const Text(
                    "Have a Feature We Should Add? Need Something Custom?",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "• management@ball-analytics.com",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
