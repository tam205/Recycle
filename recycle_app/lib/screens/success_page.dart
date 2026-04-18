import 'package:flutter/material.dart';
import 'package:recycle/HomeScreen.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  static const Color primaryGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F9F4),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(Icons.eco, size: 90, color: primaryGreen),

            const SizedBox(height: 20),

            const Text(
              "Account Created Successfully!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primaryGreen),

              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },

              child: const Text("Continue to App"),
            ),
          ],
        ),
      ),
    );
  }
}
