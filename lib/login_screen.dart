import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscureText = true;

  void _login() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    context.read<AuthBloc>().add(SignInRequested(email, password));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final screenHeight = constraints.maxHeight;
          final isSmallScreen = screenWidth < 600;
          final isLandscape = screenWidth > screenHeight;

          // Dynamic padding based on orientation and screen size
          final horizontalPadding = isSmallScreen
              ? 24.0
              : screenWidth * (isLandscape ? 0.15 : 0.2);
          final verticalPadding = isSmallScreen
              ? 40.0
              : screenHeight * (isLandscape ? 0.05 : 0.1);

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: screenHeight,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Carrot Icon
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.only(
                          bottom: isSmallScreen ? 30.0 : 50.0,
                        ),
                        child: Image.asset(
                          'assets/images/c1.jpeg',
                          height: isSmallScreen
                              ? 50
                              : isLandscape
                              ? 60
                              : 70,
                          width: isSmallScreen
                              ? 50
                              : isLandscape
                              ? 60
                              : 70,
                        ),
                      ),
                    ),

                    // Login Title
                    Text(
                      "Login",
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 28
                            : isLandscape
                            ? 34
                            : 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 8 : 12),
                    Text(
                      "Enter your email and password",
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 14
                            : isLandscape
                            ? 16
                            : 18,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 20 : 30),

                    // Email Field
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 16
                            : isLandscape
                            ? 18
                            : 20,
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        labelText: "Email",
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: isSmallScreen ? 14 : 16,
                        ),
                        hintText: "example@gmail.com",
                        hintStyle: TextStyle(
                          color: Colors.black54,
                          fontSize: isSmallScreen ? 14 : 16,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF6DC284)),
                        ),
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 16 : 24),

                    // Password Field
                    TextField(
                      controller: passwordController,
                      obscureText: _obscureText,
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 16
                            : isLandscape
                            ? 18
                            : 20,
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        labelText: "Password",
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: isSmallScreen ? 14 : 16,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF6DC284)),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                            size: isSmallScreen ? 20 : 24,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 8 : 12),

                    // Forgot Password?
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: isSmallScreen ? 12 : 14,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 20 : 30),

                    // Log In Button
                    SizedBox(
                      width: double.infinity,
                      height: isSmallScreen
                          ? 48
                          : isLandscape
                          ? 55
                          : 60,
                      child: ElevatedButton(
                        onPressed: context.read<AuthBloc>().state is AuthLoading
                            ? null
                            : _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6DC284),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        child: context.read<AuthBloc>().state is AuthLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Text(
                          "Log In",
                          style: TextStyle(
                            fontSize: isSmallScreen
                                ? 16
                                : isLandscape
                                ? 18
                                : 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 16 : 24),

                    // Don't have an account? Signup
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: isSmallScreen
                                ? 14
                                : isLandscape
                                ? 16
                                : 18,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pushReplacementNamed(
                              context, '/signup'),
                          child: Text(
                            "Signup",
                            style: TextStyle(
                              color: const Color(0xFF6DC284),
                              fontWeight: FontWeight.bold,
                              fontSize: isSmallScreen
                                  ? 14
                                  : isLandscape
                                  ? 16
                                  : 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}