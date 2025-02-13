import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// Import your pages
import 'home.dart';
import 'about.dart';
import 'contact.dart';
import 'download.dart';
import 'myteam.dart';
import 'playbook.dart';
import 'film.dart';
import 'analytics.dart';
import 'gameplan.dart';
import 'account.dart';

// A global key that allows navigation without needing a BuildContext
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  // Ensures that Flutter is initialized before any plugin usage
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase with your unique URL and ANON key
  await Supabase.initialize(
    url: 'https://vshsjbpwxegydlfpljjz.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZzaHNqYnB3eGVneWRsZnBsamp6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzgyMDUyMDEsImV4cCI6MjA1Mzc4MTIwMX0.iiw_TFEYaF3EGj35wq3JpsQsKg0r_blCTMVKNQx-Pak',
  );

  // Run the Flutter app
  runApp(BallAnalyticsApp());
}

class BallAnalyticsApp extends StatefulWidget {
  @override
  _BallAnalyticsAppState createState() => _BallAnalyticsAppState();
}

class _BallAnalyticsAppState extends State<BallAnalyticsApp> {
  @override
  void initState() {
    super.initState();
    checkForSession();
  }

  /// Checks if a user session already exists.
  ///   - If yes, navigate to HomePage immediately.
  ///   - If no, listen for changes in authentication state (e.g., after email verification).
  Future<void> checkForSession() async {
    final supabase = Supabase.instance.client;
    final session = supabase.auth.currentSession;

    if (session != null && session.user != null) {
      // User is already logged in, navigate directly to HomePage
      navigatorKey.currentState?.pushReplacement(
        MaterialPageRoute(builder: (_) => MyTeamPage()),
      );
    } else {
      // If no session, listen for auth state changes (e.g., after successful email verification)
      supabase.auth.onAuthStateChange.listen((data) {
        final session = data.session;
        if (session != null && session.user != null) {
          navigatorKey.currentState?.pushReplacement(
            MaterialPageRoute(builder: (_) => MyTeamPage()),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ball Analytics',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      // We set the initial route to '/' and define routes for quick navigation
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/about': (context) => AboutPage(),
        '/contact': (context) => ContactPage(),
        '/download': (context) => DownloadPage(),
        '/myteam': (context) => MyTeamPage(), // <-- Register named route here
        '/playbook': (context) => PlaybookPage(),
        '/film': (context) => FilmPage(),
        '/analytics': (context) => AnalyticsPage(),
        '/gameplan': (context) => GameplanPage(),
        '/account': (context) => AccountPage(),
      },
    );
  }
}