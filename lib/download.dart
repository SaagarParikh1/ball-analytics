import 'package:flutter/material.dart';
// Import your custom Navbar and the login dialog
import 'navbar.dart';
import 'login_popup.dart';

class DownloadPage extends StatelessWidget {
  const DownloadPage({Key? key}) : super(key: key);

  /// A helper widget that displays a platform name and a download button
  Widget downloadItem(String platform) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Platform name
          Text(
            platform,
            style: const TextStyle(
              fontSize: 24,
              fontFamily: 'Impact',
              color: Color(0xFF15415F),
            ),
          ),
          // Download button (currently a placeholder)
          ElevatedButton(
            onPressed: () {
              // TODO: Implement actual download functionality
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
      // Again, using a scroll view for multiple items
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Our custom Navbar
            Navbar(onLoginPressed: () => showLoginDialog(context)),
            // Main content area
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

                  // Show different platform download items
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
