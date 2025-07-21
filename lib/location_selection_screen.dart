import 'package:flutter/material.dart';
import 'wrapper.dart'; // Import Wrapper to navigate to it

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() => _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  String? _selectedZone;
  String? _selectedArea;

  final List<String> _zones = ['Banasree', 'Gulshan', 'Dhanmondi', 'Mirpur']; // Example zones
  final List<String> _areas = ['Area A', 'Area B', 'Area C', 'Area D']; // Example areas

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    return Scaffold(
      backgroundColor: Colors.white, // Set background to white
      body: SingleChildScrollView(
        child: Padding(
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

              // Location Map Icon
              Center(
                child: Image.network(
                  'https://www.gstatic.com/images/icons/material/system_gm/1x/place_gm_blue_24dp.png', // Placeholder: Replace with a more specific map icon if available
                  height: screenWidth * 0.4,
                  width: screenWidth * 0.4,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: screenHeight * 0.04),

              // Title
              const Center(
                child: Text(
                  "Select Your Location",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28, // Adjusted font size
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              // Subtitle
              Center(
                child: Text(
                  "Switch on your location to stay in tune with what's happening in your area",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16, // Adjusted font size
                    color: Colors.grey[600],
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.05),

              // Your Zone Dropdown
              Text(
                "Your Zone",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedZone,
                    hint: const Text("Select Zone"),
                    icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedZone = newValue;
                      });
                    },
                    items: _zones.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: const TextStyle(fontSize: 18)),
                      );
                    }).toList(),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.03),

              // Your Area Dropdown
              Text(
                "Your Area",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedArea,
                    hint: const Text("Types of your area"),
                    icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedArea = newValue;
                      });
                    },
                    items: _areas.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: const TextStyle(fontSize: 18)),
                      );
                    }).toList(),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.05),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: screenHeight * 0.07,
                child: ElevatedButton(
                  onPressed: () {
                    // After location selection, navigate to Wrapper.
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const Wrapper()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF53B175), // Green color from screenshot
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15), // Rounded corners
                    ),
                    elevation: 0, // No shadow
                  ),
                  child: Text(
                    "Submit",
                    style: TextStyle(fontSize: screenWidth * 0.045, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}