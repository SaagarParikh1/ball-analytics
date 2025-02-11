import 'package:flutter/material.dart';
import 'navbar.dart'; // Import the Navbar widget
import 'login_popup.dart'; // Import the login dialog

class DownloadPage extends StatelessWidget {
  const DownloadPage({Key? key}) : super(key: key);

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
            // Add Navbar here
            Navbar(onLoginPressed: () => showLoginDialog(context)), // Pass the callback to Navbar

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
