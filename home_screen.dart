// home_screen.dart

// We need Flutter's built-in tools
import 'package:flutter/material.dart';
// We need our savings math/logic
import 'savings_logic.dart';

// This is the HOME SCREEN widget
// StatefulWidget = this widget CAN change (user types, results update)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  // This creates the "state" of the screen — where all the changing data lives
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// This is WHERE THE MAGIC HAPPENS — all the logic and UI of the screen
class _HomeScreenState extends State<HomeScreen> {

  // These CONTROLLERS listen to the text fields
  // Think of them as "ears" attached to each input box
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController expensesController = TextEditingController();

  // These are the RESULTS we will show to the user
  // They start empty because the user hasn't typed anything yet
  String remainingAmount = '';
  String savingsPercentage = '';
  String savingsRating = '';
  String savingsAdvice = '';

  // This function RUNS when the user presses the "احسب" button
  void calculate() {

    // If either field is empty, stop here — we can't calculate nothing
    if (salaryController.text.isEmpty || expensesController.text.isEmpty) {
      return;
    }

    // Convert the text the user typed into actual NUMBERS we can calculate with
    // "123" (text) → 123.0 (number)
    double salary = double.parse(salaryController.text);
    double expenses = double.parse(expensesController.text);

    // Ask our savings_logic.dart to CHECK if the numbers make sense
    // For example: expenses can't be bigger than salary
    String? error = SavingsCalculator.validateInputs(salary, expenses);
    if (error != null) {
      // If there's an error, show a small popup message at the bottom of the screen
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      // Stop here — don't calculate with bad numbers
      return;
    }

    // Everything is valid! Now CREATE the calculator with the user's numbers
    // This comes from savings_logic.dart
    final calc = SavingsCalculator(salary: salary, expenses: expenses);

    // setState() tells Flutter: "The data changed — REDRAW the screen!"
    // Without this, the screen would never update visually
    setState(() {
      // Format the results nicely and save them so the UI can show them
      remainingAmount = '${calc.remainingAmount.toStringAsFixed(2)} ريال'; // 2 decimal places
      savingsPercentage = '${calc.savingsPercentage.toStringAsFixed(1)}%'; // 1 decimal place
      savingsRating = calc.savingsRating;   // e.g. "ممتاز" or "ضعيف"
      savingsAdvice = calc.savingsAdvice;   // A tip based on the result
    });
  }

  // Flutter calls this to draw the screen UI
  @override
  Widget build(BuildContext context) {

    // Scaffold is the BASE STRUCTURE of any screen
    // It gives us the top bar, body area, and more
    return Scaffold(

      // The top bar of the screen with the app title
      appBar: AppBar(title: const Text('ادخاري')),

      // The MAIN CONTENT area of the screen
      body: Padding(
        // Add 20px of space around everything so it doesn't touch the edges
        padding: const EdgeInsets.all(20),

        // Column = stack widgets VERTICALLY one below the other
        child: Column(
          children: [

            // INPUT BOX for the salary
            TextField(
              controller: salaryController,
              keyboardType: TextInputType.number, // Show NUMBER keyboard, not letters
              decoration: const InputDecoration(labelText: 'الراتب الشهري'),
            ),

            // Empty vertical space between the two fields (16 pixels)
            const SizedBox(height: 16),

            // INPUT BOX for expenses — same idea as salary field
            TextField(
              controller: expensesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'إجمالي المصروفات'),
            ),

            // Empty vertical space before the button (24 pixels)
            const SizedBox(height: 24),

            // THE CALCULATE BUTTON
            // When pressed, it calls our calculate() function above
            ElevatedButton(
              onPressed: calculate,
              child: const Text('احسب'),
            ),

            // Empty vertical space before results (24 pixels)
            const SizedBox(height: 24),

            // RESULTS — these are empty at first, then fill up after calculate() runs
            Text('المبلغ المتبقي: $remainingAmount'),   // Remaining money
            Text('نسبة الادخار: $savingsPercentage'),   // Savings percentage
            Text('التقييم: $savingsRating'),             // Rating (good/bad)
            Text('النصيحة: $savingsAdvice'),             // Personalized advice
          ],
        ),
      ),
    );
  }
}