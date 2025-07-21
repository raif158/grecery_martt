import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import shared_preferences

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  // Function to mark onboarding as complete and navigate
  Future<void> _completeOnboardingAndNavigate(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingCompleted', true);
    Navigator.pushReplacementNamed(context, '/signin_options');
  }

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery to get screen size for responsive design
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Using LayoutBuilder for more granular control over available space
          // especially useful when dealing with nested widgets or specific constraints.
          return Stack(
            children: [
              // Background Image
          Positioned.fill(
          child: Image.asset(
            'assets/images/grocery.jpeg',
            fit: BoxFit.fill,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[200],
                child: const Center(
                  child: Text(
                    'Image failed to load',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              );
            },
          ),
          ),

              // Overlay for text and button
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  // Adjust padding and height based on screen size
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05, // 5% of screen width
                    vertical: screenHeight * 0.04, // 4% of screen height
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5), // Semi-transparent overlay
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: screenHeight * 0.02), // Spacer
                      // Carrot Icon (using a simple Text for demonstration)
                      const Icon(
                        Icons.local_florist, // A generic icon, you might replace with a custom carrot SVG/image asset
                        color: Colors.white,
                        size: 40,
                      ),
                      SizedBox(height: screenHeight * 0.02), // Spacer
                      // Welcome Title
                      Text(
                        'Welcome\nto our store',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.08, // Responsive font size
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.01), // Spacer
                      // Subtitle
                      Text(
                        'Ger your groceries in as fast as one hour', // Typo "Ger" from image, keeping it as is.
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: screenWidth * 0.04, // Responsive font size
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.04), // Spacer
                      // Get Started Button
                      SizedBox(
                        width: double.infinity, // Button takes full width
                        height: screenHeight * 0.07, // Responsive button height
                        child: ElevatedButton(
                          onPressed: () => _completeOnboardingAndNavigate(context), // Call the new function
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF53B175), // Green color from image
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20), // Rounded corners
                            ),
                          ),
                          child: Text(
                            'Get Started',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * 0.045, // Responsive font size
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02), // Spacer
                      // TextButton for "Already have an account? Login"
                      TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/login'), // Changed to '/login'
                        child: Text(
                          "Already have an account? Login",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: screenWidth * 0.035, // Responsive font size
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02), // Spacer
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
