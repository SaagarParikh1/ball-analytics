import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<void> signUpUser(String email, String password) async {
    try {
      final response = await supabase.auth.signUp(email: email, password: password);
      print("User Created: ${response.user?.email}");
    } catch (e) {
      print("Error: $e");
    }
  }

  /*Future<void> signInUser(String email, String password) async {
    try {
      final response = await supabase.auth.signInWithPassword(email: email, password: password);
      print("Logged in as: ${response.user?.email}");
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> signOutUser() async {
    await supabase.auth.signOut();
    print("User logged out");
  }*/
}
