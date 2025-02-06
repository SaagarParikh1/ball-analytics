import 'package:flutter/material.dart';
import 'login_popup.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({Key? key}) : super(key: key);

  // Common header
  Widget buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.black, width: 2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              Image.asset(
                'logo.jpg',
                height: 100,
                width: 250,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 30),
            ],
          ),
          // Navigation and Login
          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/');
                },
                child: const Text(
                  'Home',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),
              const SizedBox(width: 70),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/download');
                },
                child: const Text(
                  'Download',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),
              const SizedBox(width: 70),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/about');
                },
                child: const Text(
                  'About',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),
              const SizedBox(width: 70),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/contact');
                },
                child: const Text(
                  'Contact Us',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),
              const SizedBox(width: 50),
              ElevatedButton(
                onPressed: () {
                  showLoginDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 15),
                ),
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Build the content for the contact page
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildHeader(context),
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
