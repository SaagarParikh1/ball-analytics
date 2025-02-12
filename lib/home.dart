import 'package:flutter/material.dart';
// Import your Navbar widget
import 'navbar.dart';
import 'login_popup.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  /// A reusable section widget to display a title and descriptive text
  Widget contentSection(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontFamily: 'Impact',
              color: Color(0xFF15415F),
            ),
          ),
          const SizedBox(height: 10),
          // Section Description
          Text(
            description,
            style: const TextStyle(fontSize: 18, color: Colors.black),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // By default, background is white. We use a SingleChildScrollView
      // to allow vertical scrolling if content grows beyond screen size
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Our custom Navbar with a login button
            Navbar(onLoginPressed: () => showLoginDialog(context)),
            // Main content padding
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Main heading
                  const Text(
                    "Ball Analytics' Coaching Assistant",
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Display different sections
                  contentSection(
                    'Coaching Made Simple',
                    'Streamline your coaching workflow and focus on what truly matters—coaching your team on the field. Our all-in-one platform lets you effortlessly collaborate with multiple coaches, build playbooks from scratch, seamlessly analyze game film, and generate practice scripts and game plans with ease.',
                  ),
                  contentSection(
                    'Less Clicking, More Coaching',
                    'No more wrestling with complicated data or spending hours on endless spreadsheets. Our intuitive tools let you mark up film quickly, apply insights directly from your custom playbook, and export your annotations to your existing video platforms like Hudl, Thundercloud XOS, and more.',
                  ),
                  contentSection(
                    'A Return to What Matters',
                    'Tired of software that’s heavy on analytics and light on practical application? We’re cutting out the fluff to bring you what you actually need: a streamlined coaching assistant that aligns with the way you work, not the other way around.',
                  ),
                  contentSection(
                    'See It in Action',
                    'Watch our quick tutorial to discover how seamlessly we integrate with your current film tools, how efficiently we help you build your playbook, and how smoothly you can design scripts and call sheets—so you spend less time behind a screen and more time coaching on the field.',
                  ),

                  // Spacing before video placeholder
                  const SizedBox(height: 30),

                  // Video link placeholder
                  Center(
                    child: Container(
                      width: 600,
                      height: 200,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0F0),
                        border: Border.all(color: const Color(0xFF15415F), width: 2),
                      ),
                      child: const Center(
                        child: Text(
                          "Video Link",
                          style: TextStyle(fontSize: 20, color: Color(0xFF15415F)),
                        ),
                      ),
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
