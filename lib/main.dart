import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'home.dart';
import 'about.dart';
import 'contact.dart';
import 'download.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://vshsjbpwxegydlfpljjz.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZzaHNqYnB3eGVneWRsZnBsamp6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzgyMDUyMDEsImV4cCI6MjA1Mzc4MTIwMX0.iiw_TFEYaF3EGj35wq3JpsQsKg0r_blCTMVKNQx-Pak',
  );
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

  /// ✅ Check if a user is already logged in after email verification
  Future<void> checkForSession() async {
    final supabase = Supabase.instance.client;
    final session = supabase.auth.currentSession;

    if (session != null && session.user != null) {
      // ✅ User is logged in, navigate to home screen
      navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
    } else {
      // ✅ Listen for email verification & authentication state changes
      supabase.auth.onAuthStateChange.listen((data) {
        final session = data.session;
        if (session != null && session.user != null) {
          navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ball Analytics',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey, // ✅ Use navigatorKey globally
      //home: HomePage(),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/about': (context) => AboutPage(),
        '/contact': (context) => ContactPage(),
        '/download': (context) => DownloadPage(),
      },
    );
  }
}


/*
  void initState() {
    super.initState();
    checkForSession();
  }

  Future<void> checkForSession() async {
    final supabase = Supabase.instance.client;
    final session = supabase.auth.currentSession;

    if (session != null && session.user != null) {
      // ✅ User is already logged in, navigate to home
      navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
    } else {
      // ✅ Listen for future authentication events (e.g., email verification login)
      supabase.auth.onAuthStateChange.listen((data) {
        final session = data.session;
        if (session != null && session.user != null) {
          navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
        }
      });
    }
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ball Analytics',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/about': (context) => AboutPage(),
        '/contact': (context) => ContactPage(),
        '/download': (context) => DownloadPage(),
      },
    );
  }
}
*/