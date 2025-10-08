// Activity 4: Navigation - simple Contact page reachable from Drawer
import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Contact Us',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text('Facebook: Muilie\'s Catering Services'),
            SizedBox(height: 8),
            Text('Email: muilie.yamot@example.com'),
            SizedBox(height: 8),
            Text('Phone: +63 912 345 6789'),
            SizedBox(height: 8),
            Text('Address: 123 Catering St., City, Philippines'),
          ],
        ),
      ),
    );
  }
}
