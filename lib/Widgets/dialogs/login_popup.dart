// login_popup.dart (FOLDER LOCATION)
// Authentication Dialogs: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. UTILITY FUNCTIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Shows a snackbar with the given message
/// 
/// [context] The build context
/// [message] The message to display
void _showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. AUTHENTICATION DIALOGS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Shows the login dialog
/// 
/// [context] The build context
void showLoginDialog(BuildContext context) {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Login',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  showRecoveryDialog(context);
                },
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  showRegisterDialog(context);
                },
                child: const Text(
                  "Don't Have an Account? Register Here.",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _loginUser(
                context,
                emailController.text.trim(),
                passwordController.text.trim(),
              );
            },
            child: const Text('Login'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}

/// Shows the registration dialog
/// 
/// [context] The build context
void showRegisterDialog(BuildContext context) {
  final emailController = TextEditingController();
  final organizationController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Register',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: organizationController,
              decoration: const InputDecoration(labelText: 'Organization'),
            ),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            TextField(
              controller: confirmPasswordController,
              decoration: const InputDecoration(labelText: 'Confirm Password'),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _registerUser(
                context,
                emailController.text.trim(),
                organizationController.text.trim(),
                nameController.text.trim(),
                passwordController.text.trim(),
                confirmPasswordController.text.trim(),
              );
            },
            child: const Text('Register'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}

/// Shows the password recovery dialog
/// 
/// [context] The build context
void showRecoveryDialog(BuildContext context) {
  final emailController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Password Recovery'),
        content: TextField(
          controller: emailController,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'Recovery email sent!');
            },
            child: const Text('Send Email'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              showLoginDialog(context);
            },
            child: const Text('Return to Login'),
          ),
        ],
      );
    },
  );
}

/// Shows the email verification dialog
/// 
/// [context] The build context
/// [email] The email address that needs verification
void showVerificationDialog(BuildContext context, String email) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Verify Your Email'),
        content: Text(
          'We\'ve sent a verification email to $email. Please check your inbox and follow the instructions to verify your account.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 4. AUTHENTICATION FUNCTIONS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
/// Registers a new user
/// 
/// [context] The build context
/// [email] The user's email
/// [organization] The user's organization
/// [name] The user's name
/// [password] The user's password
/// [confirmPassword] The password confirmation
Future<void> _registerUser(
  BuildContext context,
  String email,
  String organization,
  String name,
  String password,
  String confirmPassword,
) async {
  final supabase = Supabase.instance.client;

  if (email.isEmpty ||
      organization.isEmpty ||
      name.isEmpty ||
      password.isEmpty ||
      confirmPassword.isEmpty) {
    _showSnackBar(context, 'All fields are required!');
    return;
  }

  if (password != confirmPassword) {
    _showSnackBar(context, 'Passwords do not match!');
    return;
  }

  try {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );
    final user = response.user;

    if (user == null) {
      throw Exception('User creation failed.');
    }

    await supabase.from('profiles').insert({
      'id': user.id,
      'email': email,
      'organization': organization,
      'name': name,
      'created_at': DateTime.now().toIso8601String(),
    });

    showVerificationDialog(context, email);
  } catch (e) {
    _showSnackBar(context, 'Error: ${e.toString()}');
  }
}

/// Logs in a user
/// 
/// [context] The build context
/// [email] The user's email
/// [password] The user's password
Future<void> _loginUser(
  BuildContext context,
  String email,
  String password,
) async {
  final supabase = Supabase.instance.client;

  if (email.isEmpty || password.isEmpty) {
    _showSnackBar(context, 'Email and password cannot be empty!');
    return;
  }

  try {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;

    if (user == null) {
      throw Exception('Invalid credentials.');
    }

    _showSnackBar(context, 'Welcome back, $email!');
    Navigator.pop(context);
  } catch (e) {
    _showSnackBar(context, 'Error: ${e.toString()}');
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Authentication Dialogs: END
