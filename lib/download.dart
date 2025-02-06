import 'package:flutter/material.dart';
import 'login_popup.dart';

class DownloadPage extends StatelessWidget {
  const DownloadPage({Key? key}) : super(key: key);

  // Reusable header widget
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
          // Navigation and Login button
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

  // A helper widget for a download item
  Widget downloadItem(String platform) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            platform,
            style: const TextStyle(
              fontSize: 24,
              fontFamily: 'Impact',
              color: Color(0xFF15415F),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: implement download functionality
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              'Download',
              style: TextStyle(fontSize: 16, color: Colors.white),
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
            buildHeader(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 180, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Download",
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Impact',
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 30),
                  downloadItem("Windows"),
                  downloadItem("iOS (iPad/iPhone)"),
                  downloadItem("MAC"),
                  downloadItem("Linux"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
