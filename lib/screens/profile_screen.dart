import 'package:flutter/material.dart';
import 'login_screen.dart'; // Import LoginScreen

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _handleLogout(BuildContext context) {
    // Navigate back to the LoginScreen and remove all previous routes
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false, // Prevents going back to main screen
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Profile Icon
              const Icon(
                Icons.person_pin,
                color: Colors.black,
                size: 100.0,
              ),
              const SizedBox(height: 40.0),
              // Name Button
              _buildInfoButton('Name', 'Mark L. Rivera', Colors.blue),
              const SizedBox(height: 15.0),
              // Email Button
              _buildInfoButton('Email', 'user@example.com', Colors.blue),
              const SizedBox(height: 40.0),
              // Logout Button (Clickable back to LoginScreen)
              ElevatedButton(
                onPressed: () => _handleLogout(context), // Makes it clickable
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                child: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 18.0, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper function for the info buttons
  Widget _buildInfoButton(String label, String value, Color color) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30.0),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(fontSize: 18.0, color: Colors.white),
      ),
    );
    // Note: The screenshot shows buttons that act as display fields,
    // so they are implemented as colored containers for the correct look.
  }
}