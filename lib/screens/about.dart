// Activity 4: Navigation - simple About page reachable from Drawer
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Muilie\'s Catering Services',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'We provide delicious and reliable catering for events of all sizes. '
              'Our services include menu planning, food preparation, delivery, setup, and on-site staffing. '
              'We specialise in Filipino and international dishes tailored to your event and budget.',
            ),
            SizedBox(height: 12),
            Text('Services:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('- Corporate events and lunches'),
            Text('- Weddings and receptions'),
            Text('- Birthdays and private parties'),
            Text('- Reservation and event coordination'),
          ],
        ),
      ),
    );
  }
}
