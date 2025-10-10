import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'theme/theme_notifier.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/todo_provider.dart';
import 'screens/todo_screen.dart';
import 'screens/media_screen.dart';
import 'screens/video_player_screen.dart';
import 'screens/chewie_video_screen.dart';
import 'screens/audio_player_screen.dart';
import 'screens/icons_demo_screen.dart';
import 'screens/shop_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/about.dart';
import 'screens/contact.dart';
import 'screens/tabs_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/push_demo_a.dart';
import 'screens/registration_screen.dart';
import 'screens/activity5.dart';

void main() {
  runApp(const CateringServiceApp());
}

class CateringServiceApp extends StatefulWidget {
  const CateringServiceApp({super.key});

  @override
  State<CateringServiceApp> createState() => _CateringServiceAppState();
}

class _CateringServiceAppState extends State<CateringServiceApp> {
  late ThemeNotifier _notifier;

  @override
  void initState() {
    super.initState();
    // Start with default primary color from AppTheme
    _notifier = ThemeNotifier.instance;
    _notifier.setColor(AppTheme.primaryColor); // ensure default
    _notifier.load();
  }

  @override
  void dispose() {
    // nothing to dispose for now
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _notifier,
      builder: (context, _) {
        final theme = ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: _notifier.color),
          primaryColor: _notifier.color,
          appBarTheme: AppBarTheme(
            backgroundColor: _notifier.color,
            foregroundColor: Colors.white,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: _notifier.color,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          // Use withAlpha to avoid deprecated withOpacity precision-loss warning
          cardColor: _notifier.color.withAlpha((0.06 * 255).round()),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: _notifier.color),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        );

        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => CartProvider()),
            ChangeNotifierProvider(create: (_) => ThemeProvider()),
            ChangeNotifierProvider(create: (_) => TodoProvider()),
          ],
          child: Consumer<ThemeProvider>(
            builder: (context, themeProv, _) {
              return MaterialApp(
                title: 'Catering Service App',
                theme: theme,
                darkTheme: ThemeData.dark(),
                themeMode: themeProv.isDark ? ThemeMode.dark : ThemeMode.light,
                initialRoute: '/login',
                routes: {
                  '/login': (context) => const LoginScreen(),
                  '/home': (context) => const HomeScreen(),
                  '/shop': (context) => const ShopScreen(),
                  '/cart': (context) => const CartScreen(),
                  '/todo': (context) => const TodoScreen(),
                  '/register': (context) => const RegistrationScreen(),
                  '/about': (context) => const AboutScreen(),
                  '/contact': (context) => const ContactScreen(),
                  '/tabs': (context) => const TabsDemo(),
                  '/profile': (context) => const ProfileScreen(),
                  '/settings': (context) => const SettingsScreen(),
                  '/pushA': (context) => const PushDemoA(),
                  '/activity5': (context) => const Activity5Screen(),
                  '/media': (context) => const MediaScreen(),
                  '/video': (context) => const VideoPlayerScreen(),
                  '/chewie': (context) => const ChewieVideoScreen(),
                  '/audioplay': (context) => const AudioPlayerScreen(),
                  '/icons': (context) => const IconsDemoScreen(),
                },
                debugShowCheckedModeBanner: false,
              );
            },
          ),
        );
      },
    );
  }
}
