// We need Flutter's built-in tools
import 'package:flutter/material.dart';
// We need WelcomeScreen because after login we go there
import 'welcome_screen.dart';

// This screen CAN change (user is typing) so we use StatefulWidget
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // These listen to what the user types in each field
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // This stores an error message if the login fails
  String errorMessage = '';

  // This runs when the user presses "تسجيل الدخول"
  void login() {

    // Read what the user typed
    String username = usernameController.text;
    String password = passwordController.text;

    // Check if fields are empty — we can't login with nothing
    if (username.isEmpty || password.isEmpty) {
      setState(() {
        errorMessage = 'يرجى تعبئة جميع الحقول';
      });
      return;
    }

    // Simple check — the correct username and password are hardcoded here
    // In a real app this would check a database, but for learning this is fine!
    if (username == 'admin' && password == '1234') {

      // Login success! Go to WelcomeScreen and pass the username with us
      // We pass the username so WelcomeScreen can say "مرحباً يا admin!"
      Navigator.pushReplacement(
        context,
        // pushReplacement = go to new screen AND remove LoginScreen from memory
        // This means pressing back won't bring them back to login
        MaterialPageRoute(
          builder: (context) => WelcomeScreen(username: username),
        ),
      );

    } else {
      // Wrong username or password — show error message on screen
      setState(() {
        errorMessage = 'اسم المستخدم أو كلمة المرور غير صحيحة';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Top bar title
      appBar: AppBar(title: const Text('تسجيل الدخول')),

      body: Padding(
        // Space around everything so it doesn't touch the edges
        padding: const EdgeInsets.all(24),

        child: Column(
          // Center everything vertically in the middle of the screen
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // App title at the top
            const Text(
              'ادخاري 💰',
              // Make it big and bold so it looks like a title
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            // Space between title and fields
            const SizedBox(height: 40),

            // USERNAME input field
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'اسم المستخدم',
                border: OutlineInputBorder(), // Adds a border around the field
              ),
            ),

            const SizedBox(height: 16),

            // PASSWORD input field
            TextField(
              controller: passwordController,
              // obscureText = hides the password with dots ●●●●
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // ERROR MESSAGE — only shows if something goes wrong
            // If errorMessage is empty, this shows nothing
            Text(
              errorMessage,
              style: const TextStyle(color: Colors.red), // Red so user notices it
            ),

            const SizedBox(height: 16),

            // LOGIN BUTTON — calls login() when pressed
            ElevatedButton(
              onPressed: login,
              child: const Text('تسجيل الدخول'),
            ),
          ],
        ),
      ),
    );
  }
}