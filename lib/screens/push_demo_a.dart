// Activity 4: Navigation demo
// Demonstrates Navigator.push(), Navigator.pushReplacement(), and Navigator.pop().
import 'package:flutter/material.dart';

class PushDemoA extends StatelessWidget {
  const PushDemoA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Push Demo A')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('This is screen A'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PushDemoB()),
                );
              },
              child: const Text('Push to B'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const PushDemoB()),
                );
              },
              child: const Text('PushReplacement to B'),
            ),
          ],
        ),
      ),
    );
  }
}

class PushDemoB extends StatelessWidget {
  const PushDemoB({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Push Demo B')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('This is screen B'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Pop back'),
            ),
          ],
        ),
      ),
    );
  }
}
