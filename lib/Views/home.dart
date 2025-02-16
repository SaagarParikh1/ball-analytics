import 'package:flutter/material.dart';
// The login dialog if you want to show it from anywhere
import '/Widgets/login_popup.dart';
// The custom navbar
import '/Widgets/navbar.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});


  Widget contentSection(String title, String description, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 40, color: const Color(0xFF15415F)),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF15415F),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Navbar(onLoginPressed: () => showLoginDialog(context)),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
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
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF15415F),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text("Download Now"),
                  ),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 60),
              child: Column(
                children: [
                  contentSection(
                    'Coaching Made Simple',
                    'Streamline your coaching workflow and focus on what truly matters — coaching your team on the field. Our all-in-one platform lets you collaborate with multiple coaches, build playbooks from scratch, analyze game film seamlessly, and generate practice scripts and game plans effortlessly.',
                    Icons.sports,
                  ),
                  const SizedBox(height: 20),
                  contentSection(
                    'Less Clicking, More Coaching',
                    'No more wrestling with complicated data or spending hours on endless spreadsheets. Our intuitive tools let you mark up film quickly, apply insights directly from your custom playbook, and export your annotations to platforms like Hudl, Thundercloud XOS, and more.',
                    Icons.analytics,
                  ),
                  const SizedBox(height: 20),
                  contentSection(
                    'A Return to What Matters',
                    'Tired of software that’s heavy on analytics and light on practical application? We’re cutting out the fluff to bring you what you actually need: a streamlined coaching assistant that aligns with the way you work.',
                    Icons.tune,
                  ),
                  const SizedBox(height: 20),
                  contentSection(
                    'See It in Action',
                    'Watch our quick tutorial to discover how seamlessly we integrate with your current film tools, efficiently help you build your playbook, and smoothly design scripts and call sheets—so you spend less time behind a screen and more time coaching on the field.',
                    Icons.video_collection,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            Center(
              child: Container(
                width: 600,
                height: 250,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F0),
                  border: Border.all(color: const Color(0xFF15415F), width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    "Video Demo Placeholder",
                    style: TextStyle(fontSize: 22, color: Color(0xFF15415F)),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 50),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF15415F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Get Started Now"),
              ),
            ),
            const SizedBox(height: 30),
            Container(
              color:const Color.fromARGB(255, 16, 50, 73),
              padding: const EdgeInsets.all(20),
              child: const Center(
                child: Text(
                  "© 2024 Ball Analytics. All rights reserved.",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
