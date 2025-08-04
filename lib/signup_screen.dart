import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscureText = true;

  void _signup() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    context.read<AuthBloc>().add(SignUpRequested(email, password));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Signup successfully')),
            );
            Navigator.pushReplacementNamed(context, '/home');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;
            final isSmallScreen = screenWidth < 600;
            final isLandscape = screenWidth > screenHeight;

            final horizontalPadding = isSmallScreen
                ? 24.0
                : screenWidth * (isLandscape ? 0.15 : 0.2);
            final verticalPadding = isSmallScreen
                ? 40.0
                : screenHeight * (isLandscape ? 0.05 : 0.1);

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: screenHeight),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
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

                      Text(
                        "Sign Up",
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
                        "Enter your credentials to continue",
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
                          suffixIcon: emailController.text.isNotEmpty
                              ? const Icon(
                                  Icons.check,
                                  color: Color(0xFF6DC284),
                                )
                              : null,
                        ),
                        onChanged: (text) {
                          setState(() {});
                        },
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
                      SizedBox(height: isSmallScreen ? 16 : 24),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: RichText(
                          text: TextSpan(
                            text: 'By continuing you agree to our ',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: isSmallScreen ? 12 : 14,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: 'Terms of Service',
                                style: const TextStyle(
                                  color: Color(0xFF6DC284),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy Policy.',
                                style: const TextStyle(
                                  color: Color(0xFF6DC284),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: isSmallScreen ? 20 : 30),

                      // Sign Up Button
                      SizedBox(
                        width: double.infinity,
                        height: isSmallScreen
                            ? 48
                            : isLandscape
                            ? 55
                            : 60,
                        child: ElevatedButton(
                          onPressed:
                              context.read<AuthBloc>().state is AuthLoading
                              ? null
                              : _signup,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6DC284),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 0,
                          ),
                          child: context.watch<AuthBloc>().state is AuthLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  "Sign Up",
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

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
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
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                PageRouteBuilder(
                                  transitionDuration: const Duration(
                                    milliseconds: 600,
                                  ),
                                  pageBuilder: (_, __, ___) =>
                                      const LoginScreen(),
                                  transitionsBuilder:
                                      (_, animation, __, child) {
                                        final slide =
                                            Tween<Offset>(
                                              begin: const Offset(-1, 0),
                                              end: Offset.zero,
                                            ).animate(
                                              CurvedAnimation(
                                                parent: animation,
                                                curve: Curves.easeOut,
                                              ),
                                            );
                                        final fade =
                                            Tween<double>(
                                              begin: 0,
                                              end: 1,
                                            ).animate(
                                              CurvedAnimation(
                                                parent: animation,
                                                curve: Curves.easeIn,
                                              ),
                                            );
                                        return SlideTransition(
                                          position: slide,
                                          child: FadeTransition(
                                            opacity: fade,
                                            child: child,
                                          ),
                                        );
                                      },
                                ),
                              );
                            },
                            child: Text(
                              "Login",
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
