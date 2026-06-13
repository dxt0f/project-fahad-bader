// We need Flutter's built-in tools
import 'package:flutter/material.dart';
// We need HomeScreen because the button takes us there
import 'home_screen.dart';
      
// This screen doesn't change so StatelessWidget is fine
class WelcomeScreen extends StatelessWidget {

  // We RECEIVE the username from LoginScreen so we can greet the user
  final String username;
  const WelcomeScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context)  {
    return Scaffold(

      appBar: AppBar(title: const Text('الرئيسية')),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          // Center everything in the middle of the screen
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Greet the user by name using the username we received
            Text(
              'مرحباً يا $username! 👋',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // Small subtitle
            const Text(
              'جاهز تحسب مدخراتك؟',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),

            const SizedBox(height: 40),

            // BUTTON to go to the calculator screen
            ElevatedButton(
              onPressed: () {
                // Go to HomeScreen when button is pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
              child: const Text('ابدأ الحساب 🧮'),
            ),
          ],
        ),
      ),
    );
  }
}