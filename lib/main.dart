// lib/main.dart

import 'package:corpdash/login_page.dart';
import 'package:flutter/material.dart';

// The main function is the entry point for all Flutter apps.
void main() {
  // runApp inflates the given widget and attaches it to the screen.
  runApp(const CorpDashApp());
}

// This is the root widget of the application.
class CorpDashApp extends StatelessWidget {
  const CorpDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is a convenience widget that wraps a number of widgets
    // that are commonly required for material design applications.
    return MaterialApp(
      // The title of the application, used by the OS.
      title: 'CorpDash',
      // This removes the "DEBUG" banner in the top-right corner.
      debugShowCheckedModeBanner: false,
      // Defines the default visual properties, like colors and fonts, for the app.
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // This makes the UI density adaptive for different platforms.
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // The 'home' property defines the widget for the default route of the app.
      // We are setting our LoginPage as the first screen the user will see.
      home: LoginPage(),
    );
  }
}