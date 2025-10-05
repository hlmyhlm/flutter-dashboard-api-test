// lib/login_page.dart

// Import the material library which contains the core Flutter widgets.
import 'package:flutter/material.dart';
// Import the dashboard page to enable navigation to it.
import 'package:corpdash/dashboard_page.dart';

// LoginPage is a StatefulWidget because its content needs to change based on
// user input (typing in text fields) and interactions (pressing the login button).
class LoginPage extends StatefulWidget {
  // The constructor for the widget. The key is passed to the superclass to
  // help Flutter identify and manage widgets in the widget tree.
  const LoginPage({super.key});

  // The createState() method is required for any StatefulWidget. It returns an
  // instance of its corresponding State class.
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// The State class for LoginPage. The leading underscore makes it private to this file.
// This class holds the mutable state and the logic for the LoginPage.
class _LoginPageState extends State<LoginPage> {
  // TextEditingControllers are used to control the text being edited in a TextField.
  // It's important to create them as final variables within the State class.
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // This is the method that contains the authentication logic.
  void _login() {
    // We retrieve the current text from the controllers.
    final String username = _usernameController.text;
    final String password = _passwordController.text;

    // This is our "dummy" authentication. In a real corporate app, this would
    // be a call to a secure authentication service (e.g., an API endpoint).
    if (username == 'admin' && password == 'password') {
      // If authentication is successful, we navigate to the DashboardPage.
      // Navigator.push adds a new route (screen) to the top of the navigation stack.
      Navigator.push(
        context,
        // MaterialPageRoute provides a platform-adaptive transition.
        MaterialPageRoute(
          // The builder function creates the destination widget.
          // We pass the username to the DashboardPage's constructor to personalize it.
          // This is the recommended way to pass data to a new screen.[1, 2]
          builder: (context) => DashboardPage(username: username),
        ),
      );
    } else {
      // If authentication fails, we show feedback to the user.
      // ScaffoldMessenger is used to manage SnackBars at the bottom of the screen.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid username or password'),
          backgroundColor: Colors.red, // Use a distinct color for errors.
        ),
      );
    }
  }

  // The dispose method is a lifecycle method that is called when the State object
  // is permanently removed from the widget tree.
  @override
  void dispose() {
    // It's crucial to dispose of controllers to free up resources and prevent memory leaks.
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // The build method is called by the framework whenever the widget needs to be
  // rendered. It returns the widget tree that defines the UI for this screen.
  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic visual layout structure for a Material Design screen.
    return Scaffold(
      appBar: AppBar(
        title: const Text('CorpDash Login'),
      ),
      // Padding adds space around its child widget.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // Column arranges its children widgets vertically.
        child: Column(
          // mainAxisAlignment centers the children along the vertical axis.
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment stretches the children to fill the horizontal space.
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Username TextField
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            // Password TextField
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 24.0),
            // Login Button
            ElevatedButton(
              onPressed: _login,
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}