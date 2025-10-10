import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class IconsDemoScreen extends StatefulWidget {
  const IconsDemoScreen({super.key});

  @override
  State<IconsDemoScreen> createState() => _IconsDemoScreenState();
}

class _IconsDemoScreenState extends State<IconsDemoScreen> {
  Color _iconColor = Colors.blue;
  double _iconSize = 36;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Icons Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.favorite, color: _iconColor, size: _iconSize),
                const SizedBox(width: 12),
                FaIcon(
                  FontAwesomeIcons.bell,
                  color: _iconColor,
                  size: _iconSize,
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _iconColor = _iconColor == Colors.blue
                          ? Colors.red
                          : Colors.blue;
                    });
                  },
                  child: const Text('Toggle Color'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _iconSize = _iconSize == 36 ? 56 : 36;
                    });
                  },
                  child: const Text('Toggle Size'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Custom font sample (Poppins):', style: GoogleFonts.poppins()),
            Text(
              'Heading (Roboto)',
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
