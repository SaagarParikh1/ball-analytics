import 'package:flutter/material.dart';
import 'navbar.dart';
import 'login_popup.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  /// A reusable section widget to display a title and descriptive text
  Widget contentSection(String title, String description, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 40, color: const Color(0xFF15415F)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF15415F),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  description,
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Custom Navbar
            Navbar(onLoginPressed: () => showLoginDialog(context)),

            // Hero Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
              color: const Color(0xFF15415F),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Ball Analytics' Coaching Assistant",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "The all-in-one platform for coaches to collaborate, analyze game film, and build playbooks effortlessly.",
                    style: TextStyle(fontSize: 20, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      // Implement download action
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF15415F),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    child: const Text("Download Now"),
                  ),
                ],
              ),
            ),

            // Main Content Sections
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  contentSection(
                    'Coaching Made Simple',
                    'Streamline your workflow and focus on what truly matters—coaching your team. '
                    'Collaborate with multiple coaches, build playbooks, analyze game film, and generate practice scripts effortlessly.',
                    Icons.sports,
                  ),
                  contentSection(
                    'Less Clicking, More Coaching',
                    'No more wrestling with complicated data or endless spreadsheets. '
                    'Quickly mark up film, apply insights directly from your custom playbook, and export annotations to platforms like Hudl and XOS.',
                    Icons.analytics,
                  ),
                  contentSection(
                    'A Return to What Matters',
                    'Tired of software overloaded with analytics but lacking practicality? '
                    'Our streamlined coaching assistant is built to match your workflow—no fluff, just what you need.',
                    Icons.tune,
                  ),
                  contentSection(
                    'See It in Action',
                    'Watch our tutorial to see seamless integration with your film tools, '
                    'efficient playbook building, and smooth practice planning.',
                    Icons.video_collection,
                  ),

                  // Video Placeholder Section
                  const SizedBox(height: 40),
                  Center(
                    child: Container(
                      width: 600,
                      height: 250,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0F0),
                        border: Border.all(color: const Color(0xFF15415F), width: 2),
                      ),
                      child: const Center(
                        child: Text(
                          "Video Demo",
                          style: TextStyle(fontSize: 22, color: Color(0xFF15415F)),
                        ),
                      ),
                    ),
                  ),

                  // Download Section
                  const SizedBox(height: 50),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // Implement download action
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF15415F),
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      child: const Text("Get Started Now"),
                    ),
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
