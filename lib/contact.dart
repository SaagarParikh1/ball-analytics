import 'package:flutter/material.dart';
import 'login_popup.dart';
import 'navbar.dart'; // Import navbar.dart

class ContactPage extends StatelessWidget {
  const ContactPage({Key? key}) : super(key: key);

  // Build the content for the contact page
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Use the custom navbar here
            Navbar(onLoginPressed: () => showLoginDialog(context)),  // Reusable Navbar

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 180, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  const Text("• management@ball-analytics.com", style: TextStyle(fontSize: 18)),
                  const SizedBox(height: 30),
                  // Feature Suggestion
                  const Text(
                    "Have a Feature We Should Add? Need Something Custom?",
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text("• management@ball-analytics.com", style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
