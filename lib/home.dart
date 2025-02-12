import 'package:flutter/material.dart';
import 'navbar.dart';
import 'login_popup.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  /// Reusable Feature Card
  Widget featureCard(IconData icon, String title, String description) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 400),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            spreadRadius: 2,
            offset: Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: Color(0xFF0D3B66)),
          SizedBox(height: 15),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D3B66),
            ),
          ),
          SizedBox(height: 10),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
          ),
        ],
      ),
    );
  }

  /// Call-to-Action Download Section
  Widget downloadSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 50, horizontal: 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D3B66), Color(0xFF15415F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Text(
            "Get Started Today",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Download Ball Analytics' Coaching Assistant and enhance your team's performance.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.white70),
          ),
          SizedBox(height: 20),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Color(0xFF0D3B66),
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                shadowColor: Colors.black26,
                elevation: 5,
              ),
              icon: Icon(Icons.download),
              label: Text("Download Now"),
            ),
          ),
        ],
      ),
    );
  }

  /// Demo Video Section
  Widget demoVideoSection() {
    return Container(
      width: 600,
      height: 320,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage('assets/demo_thumbnail.jpg'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            spreadRadius: 2,
            offset: Offset(2, 4),
          ),
        ],
      ),
      child: Center(
        child: IconButton(
          icon: Icon(Icons.play_circle_fill, size: 80, color: Colors.white),
          onPressed: () {
            // Open Video Player
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Navbar
            Navbar(onLoginPressed: () => showLoginDialog(context)),

            // Hero Section
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 80),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D3B66), Color(0xFF15415F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Ball Analytics' Coaching Assistant",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "The all-in-one tool to simplify coaching, analyze game film, and elevate your team’s performance.",
                    
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.white70),
                  ),
                  SizedBox(height: 35),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0xFF0D3B66),
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 18),
                        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text("Download Now"),
                    ),
                  ),
                ],
              ),
            ),

            // Features Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Why Choose Us?",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0D3B66)),
                  ),
                  SizedBox(height: 30),
                  GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      featureCard(Icons.sports, 'Coaching Made Simple', 'Easily collaborate, build playbooks, and analyze game film.'),
                      featureCard(Icons.timeline, 'Less Clicking, More Coaching', 'Quickly mark up film and export insights seamlessly.'),
                      featureCard(Icons.filter_list, 'Focus on What Matters', 'Forget bloated software—streamline your workflow.'),
                      featureCard(Icons.video_library, 'See It in Action', 'Watch how we optimize your coaching process.'),
                    ],
                  ),
                ],
              ),
            ),

            // Demo Section
            demoVideoSection(),

            // Download CTA
            downloadSection(),

            // Footer
            Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              color: Color(0xFF0D3B66),
              child: Center(
                child: Text("© 2025 Ball Analytics. All Rights Reserved.", style: TextStyle(color: Colors.white70)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
