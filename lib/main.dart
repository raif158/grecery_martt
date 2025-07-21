import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';
import 'cart_bloc.dart';
import 'cart_screen.dart';
import 'onboard_screen.dart';
import 'wrapper.dart';
import 'splash_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'home_screen.dart';
//import 'onboarding_screen.dart'; // Import the OnboardingScreen
import 'signin_options_screen.dart';
import 'phone_number_screen.dart';
import 'phone_verification_screen.dart';
import 'location_selection_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const GroceryMartApp());
}

class GroceryMartApp extends StatelessWidget {
  const GroceryMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()..add(CheckAuthStatus())),
        BlocProvider(create: (_) => CartBloc()),       ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (_) => const SplashScreen(),
          '/onboarding': (_) => const OnboardingScreen(), // Add onboarding route
          '/signin_options': (_) => const SignInOptionsScreen(), // Add sign-in options route
          '/phone_number': (_) => const PhoneNumberScreen(), // Add phone number route
          '/phone_verification': (context) {
            final phoneNumber = ModalRoute.of(context)!.settings.arguments as String;
            return PhoneVerificationScreen(phoneNumber: phoneNumber);
          },
          '/location_selection': (_) => const LocationSelectionScreen(), // Add location selection route
          '/login': (_) => const LoginScreen(),
          '/signup': (_) => const SignupScreen(),
          '/home': (_) => const HomeScreen(),
          '/cart': (_) => const CartScreen(),
        },
      ),
    );
  }
}
