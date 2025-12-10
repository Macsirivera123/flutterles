import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Post/Feed Card
              Card(
                elevation: 0,
                child: Column(
                  children: [
                    // Post Header
                    ListTile(
                      leading: const Icon(Icons.facebook, color: Colors.blue),
                      title: const Text('Mark Lester Rivera', style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: const Text('Hello!'),
                    ),
                    // Post Content (Large Blue Block)
                    Container(
                      height: 200,
                      width: double.infinity,
                      color: Colors.blue,
                      alignment: Alignment.center,
                      child: const Text(
                        'Facebook',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // Action Buttons (Like, Comment, Share)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildActionButton('Like', Colors.blue),
                          _buildActionButton('Comment', Colors.blue),
                          _buildActionButton('Share', Colors.blue),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // You can add more posts here
            ],
          ),
        ),
      ),
    );
  }

  // Helper function to create the action buttons
  Widget _buildActionButton(String text, Color color) {
    return ElevatedButton(
      onPressed: () {
        debugPrint('$text clicked!');
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
}