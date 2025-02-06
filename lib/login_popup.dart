import 'package:flutter/material.dart';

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
            onPressed: () {
              registerUser(
                context,
                emailController.text,
                organizationController.text,
                nameController.text,
                passwordController.text,
                confirmPasswordController.text,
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

/// Attempts to register a user.
void registerUser(
  BuildContext context,
  String email,
  String organization,
  String name,
  String password,
  String confirmPassword,
) {
  if (email.isEmpty ||
      organization.isEmpty ||
      name.isEmpty ||
      password.isEmpty ||
      confirmPassword.isEmpty) {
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

  bool userExists = users.any((user) => user['email'] == email);
  if (userExists) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("This email is already registered.")),
    );
    return;
  }

  users.add({
    'email': email,
    'organization': organization,
    'name': name,
    'password': password,
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Registration successful! You can now log in.")),
  );
  Navigator.pop(context); // Close the register dialog
  showLoginDialog(context);
}

/// Attempts to log in a user.
void loginUser(BuildContext context, String email, String password) {
  if (email.isEmpty || password.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Both email and password are required!")),
    );
    return;
  }

  Map<String, String>? user;
try {
  user = users.firstWhere(
    (user) => user['email'] == email && user['password'] == password,
  );
} catch (e) {
  user = null;
}


  if (user != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Welcome back, ${user['name']}!")),
    );
    Navigator.pop(context); // Close the login dialog
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Invalid email or password.")),
    );
  }
}
