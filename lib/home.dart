import 'package:flutter/material.dart';
import 'login_popup.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  // A helper method to create the common header (navigation bar)
  Widget buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.green,
        border: Border(
          bottom: BorderSide(color: Colors.black, width: 2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo container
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
          // Navigation tabs and Login button
          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/');
                },
                child: const Text(
                  'Home',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(width: 70),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/download');
                },
                child: const Text(
                  'Download',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(width: 70),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/about');
                },
                child: const Text(
                  'About',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(width: 70),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/contact');
                },
                child: const Text(
                  'Contact Us',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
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

  // A helper method for content sections
  Widget contentSection(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontFamily: 'Impact',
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
    );
  }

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
                    "Ball Analytics' Coaching Assistant",
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 30),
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
                  const SizedBox(height: 30),
                  // Video placeholder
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
