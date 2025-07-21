import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For input formatters

class PhoneVerificationScreen extends StatefulWidget {
  final String phoneNumber; // This could be passed from the previous screen

  const PhoneVerificationScreen({super.key, this.phoneNumber = "+880 1787 638686"}); // Default for example

  @override
  State<PhoneVerificationScreen> createState() => _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  final List<TextEditingController> _otpControllers =
  List.generate(4, (index) => TextEditingController()); // Changed to 4 digits
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode()); // Changed to 4 focus nodes

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged(String value, int index) {
    if (value.length == 1 && index < _otpControllers.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    // If all OTP fields are filled, you can trigger verification
    if (_otpControllers.every((controller) => controller.text.isNotEmpty)) {
      _verifyOtp();
    }
  }

  void _verifyOtp() {
    String otp = _otpControllers.map((controller) => controller.text).join();
    print('Verifying OTP: $otp for phone: ${widget.phoneNumber}');
    // On successful verification, navigate to location selection
    Navigator.pushReplacementNamed(context, '/location_selection');
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    return Scaffold(
      backgroundColor: Colors.white, // White background
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06, vertical: screenHeight * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 24),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: screenHeight * 0.04),

                // Title
                const Text(
                  "Enter your 4-digit code",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),

                // Code input label (from screenshot)
                Text(
                  "Code",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),

                // OTP Input Fields (4 digits)
                Row(
                  mainAxisAlignment: MainAxisAlignment.start, // Align to start for the dashes
                  children: List.generate(4, (index) {
                    return Container(
                      width: screenWidth * 0.12, // Width of each box
                      margin: EdgeInsets.only(right: screenWidth * 0.02), // Spacing between boxes
                      child: TextField(
                        controller: _otpControllers[index],
                        focusNode: _focusNodes[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: "-", // Placeholder dash
                          hintStyle: const TextStyle(color: Colors.grey),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey.shade300, width: 2), // Underline border
                          ),
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black, width: 2), // Focus border
                          ),
                          counterText: "", // Hide character counter
                        ),
                        style: const TextStyle(fontSize: 24, color: Colors.black, fontWeight: FontWeight.bold),
                        onChanged: (value) => _onOtpChanged(value, index),
                      ),
                    );
                  }),
                ),
                SizedBox(height: screenHeight * 0.04),

                // Resend Code and Next Button
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter, // Align to bottom
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // Take minimum space
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                print('Resend code to ${widget.phoneNumber}');
                              },
                              child: const Text(
                                "Resend Code",
                                style: TextStyle(
                                  color: Color(0xFF6DC284), // Green color for resend
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Container(
                              width: screenWidth * 0.18, // Size of the circular button
                              height: screenWidth * 0.18,
                              decoration: BoxDecoration(
                                color: const Color(0xFF6DC284), // Green color
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    spreadRadius: 2,
                                    blurRadius: 5,
                                    offset: const Offset(0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 28),
                                onPressed: _verifyOtp,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.04), // Spacing before keyboard
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Custom Number Pad
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: Colors.white, // Or a slightly off-white for distinction
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), // Disable scrolling
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.8, // Adjust for button height
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  List<String> keyValues = [
                    "1", "2", "3", "4", "5", "6", "7", "8", "9",
                    "+*#", "0", "backspace"
                  ];
                  String keyValue = keyValues[index];

                  if (keyValue == "backspace") {
                    return _buildNumberPadButton(
                      Icon(Icons.backspace_outlined, color: Colors.black54),
                      onPressed: () {
                        for (int i = _otpControllers.length - 1; i >= 0; i--) {
                          if (_otpControllers[i].text.isNotEmpty) {
                            _otpControllers[i].clear();
                            _focusNodes[i].requestFocus();
                            break;
                          }
                        }
                      },
                    );
                  } else if (keyValue == "+*#") {
                    return _buildNumberPadButton(
                      const Text("+*#", style: TextStyle(fontSize: 22, color: Colors.black)),
                      onPressed: () {
                        // Handle special characters if needed, or disable
                      },
                    );
                  } else {
                    return _buildNumberPadButton(
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(keyValue, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: Colors.black)),
                          if (keyValue == "2") const Text("ABC", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "3") const Text("DEF", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "4") const Text("GHI", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "5") const Text("JKL", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "6") const Text("MNO", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "7") const Text("PQRS", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "8") const Text("TUV", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          if (keyValue == "9") const Text("WXYZ", style: TextStyle(fontSize: 10, color: Colors.grey)),
                        ],
                      ),
                      onPressed: () {
                        for (int i = 0; i < _otpControllers.length; i++) {
                          if (_otpControllers[i].text.isEmpty) {
                            _otpControllers[i].text = keyValue;
                            _onOtpChanged(keyValue, i);
                            break;
                          }
                        }
                      },
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberPadButton(Widget child, {VoidCallback? onPressed}) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100, // Light grey background for buttons
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: child),
      ),
    );
  }
}