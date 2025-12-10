import 'package:flutter/material.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Message'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            // Chat Header
            ListTile(
              leading: const Icon(Icons.facebook, color: Colors.blue),
              title: const Text('Mark Lester Rivera', style: TextStyle(fontWeight: FontWeight.bold)),
              trailing: ElevatedButton(
                onPressed: () {
                  debugPrint('Call button clicked!');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                child: const Text('Call', style: TextStyle(color: Colors.white)),
              ),
            ),
            const Divider(),
            // Messages
            Expanded(
              child: ListView(
                children: <Widget>[
                  // Received Message (Grey)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 5.0),
                      padding: const EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      child: const Text('Hello'),
                    ),
                  ),
                  // Sent Message (Blue)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 5.0),
                      padding: const EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      child: const Text('Hello', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            // Message Actions (Read and Send buttons)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  _buildMessageAction('Read', Colors.blue),
                  _buildMessageAction('Send', Colors.blue),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function for message action buttons
  Widget _buildMessageAction(String text, Color color) {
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