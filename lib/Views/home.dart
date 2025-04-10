// =============================================================================
// HOME VIEW
// Main landing page of the application showcasing key features and benefits
// =============================================================================

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/material.dart';
import '/Widgets/dialogs/login_popup.dart';
import '/Widgets/navigation/navbar.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. HOME PAGE WIDGET =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// The main landing page of the application.
/// 
/// This view presents the core value proposition and features of Ball Analytics,
/// including a video demo section and call-to-action button.
class HomePage extends StatelessWidget {
  /// Creates a new instance of [HomePage]
  const HomePage({super.key});

  /// Creates a styled content section with title, description, and icon.
  /// 
  /// Parameters:
  /// - [title] The section's heading text
  /// - [description] The section's body text
  /// - [icon] The icon to display next to the title
  /// 
  /// Returns a [Container] with consistent styling and layout.
  Widget _buildContentSection(String title, String description, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF15415F), size: 28),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF15415F),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the video demo section with a play button overlay.
  Widget _buildVideoDemo() {
    return Center(
      child: Container(
        width: 600,
        height: 300,
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border.all(color: Colors.white, width: 3),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black45,
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              Icons.play_circle_fill,
              color: Colors.white,
              size: 80,
            ),
            Positioned(
              bottom: 15,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Watch Demo",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the call-to-action button section.
  Widget _buildCallToAction() {
    return Center(
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF15415F),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 22),
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 8,
        ),
        child: const Text("Get Started Now"),
      ),
    );
  }

  /// Builds the footer section with copyright information.
  Widget _buildFooter() {
    return Container(
      color: const Color(0xFF103249),
      padding: const EdgeInsets.all(20),
      child: const Center(
        child: Text(
          "© 2025 Ball Analytics. All rights reserved.",
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Navbar(onLoginPressed: () => showLoginDialog(context)),
            
            // Hero Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome to Ball Analytics',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Your all-in-one coaching platform for football analytics, film study, and game planning.',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Feature Sections
                  _buildContentSection(
                    'Less Clicking, More Coaching',
                    'No more wrestling with complicated data or spending hours on endless spreadsheets. Our intuitive tools let you mark up film quickly, apply insights directly from your custom playbook, and export your annotations to platforms like Hudl, Thundercloud XOS, and more.',
                    Icons.analytics,
                  ),
                  const SizedBox(height: 25),
                  _buildContentSection(
                    'A Return to What Matters',
                    'Tired of software that\'s heavy on analytics and light on practical application? We\'re cutting out the fluff to bring you what you actually need: a streamlined coaching assistant that aligns with the way you work.',
                    Icons.tune,
                  ),
                  const SizedBox(height: 25),
                  _buildContentSection(
                    'See It in Action',
                    'Watch our quick tutorial to discover how seamlessly we integrate with your current film tools, efficiently help you build your playbook, and smoothly design scripts and call sheets—so you spend less time behind a screen and more time coaching on the field.',
                    Icons.video_collection,
                  ),
                ],
              ),
            ),

            // Video Demo Section
            const SizedBox(height: 40),
            _buildVideoDemo(),

            // Call to Action Section
            const SizedBox(height: 50),
            _buildCallToAction(),

            // Footer Section
            const SizedBox(height: 40),
            _buildFooter(),
          ],
        ),
      ),
    );
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Home View: END
