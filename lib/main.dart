import 'package:flutter/material.dart';
import 'home.dart';
import 'about.dart';
import 'contact.dart';
import 'download.dart';

void main() {
  runApp(BallAnalyticsApp());
}

class BallAnalyticsApp extends StatelessWidget {
  @override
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
