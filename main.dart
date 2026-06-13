// We need Flutter's built-in tools (buttons, colors, screens, etc.)
import 'package:flutter/material.dart';
// We need our login screen — this is the first screen the user sees
import 'login_screen.dart';

// This is the STARTING POINT of the app — Dart always looks for main() first
void main() {
  // Tell Flutter: "Take MyApp and show it on the phone screen"
  runApp(const MyApp());
}

// We're creating the APP ITSELF as a widget (blueprint)
// StatelessWidget = this widget never changes, it's just a shell
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ادخاري',
      debugShowCheckedModeBanner: false,
      // LoginScreen is the first screen now — user must login before anything
      home: const LoginScreen(),
    );
  }
}