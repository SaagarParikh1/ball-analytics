// routes.dart (FOLDER LOCATION)
// Application Routes: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/material.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. IMPORT VIEWS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'Views/home.dart';
import 'Views/about.dart';
import 'Views/contact.dart';
import 'Views/download.dart';
import 'Views/myteam.dart';
import 'Views/playbook.dart';
import 'Views/film.dart';
import 'Views/analytics.dart';
import 'Views/gameplan.dart';
import 'Views/account.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. ROUTE DEFINITIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Manages application routes and navigation
class AppRoutes {
  /// Home page route
  static const String home = '/';
  
  /// About page route
  static const String about = '/about';
  
  /// Contact page route
  static const String contact = '/contact';
  
  /// Download page route
  static const String download = '/download';
  
  /// My Team page route
  static const String myteam = '/myteam';
  
  /// Playbook page route
  static const String playbook = '/playbook';
  
  /// Film page route
  static const String film = '/film';
  
  /// Analytics page route
  static const String analytics = '/analytics';
  
  /// Game Plan page route
  static const String gameplan = '/gameplan';
  
  /// Account page route
  static const String account = '/account';

  /// Returns a map of all application routes
  /// 
  /// Each route is mapped to its corresponding page widget builder
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomePage(),
      about: (context) => const AboutPage(),
      contact: (context) => const ContactPage(),
      download: (context) => const DownloadPage(),
      myteam: (context) => const MyTeamPage(),
      playbook: (context) => const PlaybookPage(),
      film: (context) => const FilmPage(),
      analytics: (context) => const AnalyticsPage(),
      gameplan: (context) => const GamePlanPage(),
      account: (context) => const AccountPage(),
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Application Routes: END
