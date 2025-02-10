import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// A global in-memory list to simulate saving users.
List<Map<String, String>> users = [];

/// Shows the Login dialog.
void showLoginDialog(BuildContext context) {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Login',
          style: TextStyle(
            color: Color(0xFF15415F),
            decoration: TextDecoration.underline,
            fontSize: 24,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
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
                    style: TextStyle(
                      color: Color(0xFF15415F),
                      fontWeight: FontWeight.bold,
                    ),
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
                    style: TextStyle(
                      color: Color(0xFF15415F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              loginUser(context, emailController.text, passwordController.text);
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              'Login',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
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

/// Shows the Register dialog.
void showRegisterDialog(BuildContext context) {
  TextEditingController emailController = TextEditingController();
  TextEditingController organizationController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

 showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Register',
          style: TextStyle(
            color: Color(0xFF15415F),
            decoration: TextDecoration.underline,
            fontSize: 24,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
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
                decoration: const InputDecoration(labelText: 'Name (First Last)'),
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
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await registerUser(
                context,
                emailController.text.trim(),
                organizationController.text.trim(),
                nameController.text.trim(),
                passwordController.text.trim(),
                confirmPasswordController.text.trim(),
              );
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              'Register',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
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

/// Shows the Password Recovery dialog.
void showRecoveryDialog(BuildContext context) {
  TextEditingController emailController = TextEditingController();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Password Recovery',
          style: TextStyle(
            color: Color(0xFF15415F),
            decoration: TextDecoration.underline,
            fontSize: 24,
          ),
        ),
        content: TextField(
          controller: emailController,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Recovery email sent!')),
              );
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              'Send Email',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              showLoginDialog(context);
            },
            child: const Text(
              'Return to Login',
              style: TextStyle(
                color: Color(0xFF15415F),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}

void showVerificationDialog(BuildContext context, String email) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevent dismissing the dialog without user action
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          'Verify Your Email',
          style: TextStyle(
            color: Color(0xFF15415F),
            fontSize: 24,
            decoration: TextDecoration.underline,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "A verification email has been sent to your email address. Please check your inbox and click on the confirmation link to activate your account.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              "Email: $email",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Close popup
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}




/// Attempts to register a user.
Future<void> registerUser(
  BuildContext context,
  String email,
  String organization,
  String name,
  String password,
  String confirmPassword,
) async {
  final supabase = Supabase.instance.client;

  // Validate inputs
  if (email.isEmpty || organization.isEmpty || name.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("All fields are required!")),
    );
    return;
  }

  if (password != confirmPassword) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Passwords do not match!")),
    );
    return;
  }

  try {
    // 1️⃣ Sign up user in Supabase Authentication
    final response = await supabase.auth.signUp(email: email, password: password);
    final user = response.user;

    if (user == null) {
      throw Exception("User creation failed.");
    }

    // 2️⃣ Check if the user needs to confirm their email
   /* if (user.emailConfirmedAt == null || DateTime.parse(user.emailConfirmedAt!).isAfter(DateTime.now()) == false) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Check your email to confirm your account before logging in.")),
  );
  return; // Stop login until email is confirmed
  }*/

    // 3️⃣ Store user details in 'profiles' table
    await supabase.from('profiles').insert({
      'id': user.id,
      'email': email,
      'organization': organization,
      'name': name,
      'created_at': DateTime.now().toIso8601String(),
    });

    // 3️⃣ Show verification popup
    showVerificationDialog(context, email);

    // 4️⃣ Log in user after successful registration
    //await loginUser(context, email, password);

  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: ${e.toString()}")),
    );
  }
}



/// Attempts to log in a user.
Future<void> loginUser(BuildContext context, String email, String password) async {
  final supabase = Supabase.instance.client;

  try {
    // Sign in user
    final response = await supabase.auth.signInWithPassword(email: email, password: password);

    final user = response.user;
    if (user == null) {
      throw Exception("Login failed. Invalid credentials.");
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Welcome back, ${email}!")),
    );

    Navigator.pop(context); // Close the login/register dialog
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: ${e.toString()}")),
    );
  }
}

/*Future<void> resendVerificationEmail(String email) async {
  final supabase = Supabase.instance.client;

  try {
    await supabase.auth.resend(
      type: AuthResendType.signup, // ✅ Specify resend type
      email: email, // ✅ Pass email as a named argument
    );

    ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
      const SnackBar(content: Text("Verification email resent! Check your inbox.")),
    );
  } catch (e) {
    ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
      SnackBar(content: Text("Error: ${e  .toString()}")),
    );
  }
}*/
