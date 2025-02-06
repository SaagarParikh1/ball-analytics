import 'package:flutter/material.dart';
import 'login_popup.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  // Reusable header widget
  Widget buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.black, width: 2)),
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
          // Navigation buttons and Login button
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

  // A widget to build a section title and paragraph
  Widget section(String title, String content) {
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
            content,
            style: const TextStyle(fontSize: 18),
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
                    "About Ball Analytics",
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 30),
                  section(
                    "Our Story",
                    "Ball Analytics was born from a desire to bring coaching back to the field—where it belongs. It started in a film room at Purdue University's Kozuch Football Performance Complex, where hours were wasted tediously entering data into spreadsheets. Week after week, graduate assistants and offensive coordinators spent their weekends hunched over keyboards, breaking down film play by play and copying endless formations into practice scripts. The process was slow, clunky, and took valuable time away from what mattered most: building a winning strategy and connecting with players on the field. Watching this frustration unfold, our founder knew there had to be a better way—one that merged efficiency with the realities of a coach’s workflow. A way to strip away the unnecessary clicks and keystrokes so coaches could focus on coaching, not clerical work.",
                  ),
                  section(
                    "Our Founder",
                    "Ball Analytics is owned and managed by Christian Gelov, a former Purdue University quarterback and a recent graduate in Aeronautical and Astronautical Engineering. His unique blend of technical expertise and high-level playing experience gives him a rare perspective. As a student-athlete, Christian witnessed firsthand the inefficiencies that weighed down even top-tier programs. Leveraging his background in engineering and his deep understanding of the game, he set out to design software that solves the real challenges coaches face every day.",
                  ),
                  section(
                    "Our Mission",
                    "Our mission is simple: Coaching Made Simple. We offer a platform designed by football coaches and players, for football coaches and players. We’re not here to drown you in unnecessary data or flashy analytics. Instead, we focus on practical solutions: efficient film annotation, seamless playbook building, quick practice script creation, and hassle-free game-planning. We want to free up your time so you can do what you do best—coach your team to victory.",
                  ),
                  section(
                    "Why Ball Analytics?",
                    "At the heart of it all, Ball Analytics is about returning to the essence of football coaching. We blend engineering precision with a coach’s intuitive feel for the game. Our software isn’t just another product—it’s a direct response to the challenges coaches face, engineered by someone who has stood in their shoes. We’re here to help you reclaim your time, streamline your process, and step onto the field with the confidence that every behind-the-scenes detail has been handled. With Ball Analytics, you get to focus on what truly matters—developing great athletes, refining winning strategies, and enjoying the game you love.",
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
