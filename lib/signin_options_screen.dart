import 'package:flutter/material.dart';

class SignInOptionsScreen extends StatelessWidget {
  const SignInOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign In"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Choose how to sign in",
              style: TextStyle(
                fontSize: screenWidth * 0.06,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: screenHeight * 0.05),
            // Facebook Sign In Button
            SizedBox(
              width: double.infinity,
              height: screenHeight * 0.07,
              child: ElevatedButton.icon(
                onPressed: () {

                  print('Sign in with Facebook');
                },
                icon: const Icon(Icons.facebook, color: Colors.white),
                label: Text(
                  "Continue with Facebook",
                  style: TextStyle(fontSize: screenWidth * 0.045, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4267B2), // Facebook blue
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            // Google Sign In Button
            SizedBox(
              width: double.infinity,
              height: screenHeight * 0.07,
              child: ElevatedButton.icon(
                onPressed: () {

                  print('Sign in with Google');
                },
                icon: Image.network(
                  'https://img.icons8.com/color/48/000000/google-logo.png', // Google icon
                  height: screenHeight * 0.03,
                  width: screenHeight * 0.03,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.g_mobiledata, color: Colors.black),
                ),
                label: Text(
                  "Continue with Google",
                  style: TextStyle(fontSize: screenWidth * 0.045, color: Colors.black87),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: Colors.grey),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            // Divider
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
                  child: Text(
                    "OR",
                    style: TextStyle(fontSize: screenWidth * 0.04, color: Colors.grey),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            SizedBox(height: screenHeight * 0.02),
            // Phone Number Sign In Button
            SizedBox(
              width: double.infinity,
              height: screenHeight * 0.07,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/phone_number');
                },
                icon: const Icon(Icons.phone, color: Colors.white),
                label: Text(
                  "Continue with Phone Number",
                  style: TextStyle(fontSize: screenWidth * 0.045, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF53B175), // Green color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login'); // Option to go to traditional login
              },
              child: Text(
                "Already have an account? Login with Email",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: screenWidth * 0.038,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
