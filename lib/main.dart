import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const CateringServiceApp());
}

class CateringServiceApp extends StatelessWidget {
  const CateringServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catering Service App',
      theme: AppTheme.themeData,
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
