import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'splash_screen.dart';
import 'welcome_page.dart';
import 'signup_screen.dart';
import 'login_screen.dart';
import 'home_page.dart';
import 'chat_screen.dart';
import 'profile_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();

  await Hive.openBox('users');

  runApp(MamanBolApp());
}

class MamanBolApp extends StatefulWidget {
  @override
  _MamanBolAppState createState() => _MamanBolAppState();
}

class _MamanBolAppState extends State<MamanBolApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bagdar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F4FF),
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16.0)),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/splash': (context) => SplashScreen(),
        '/': (context) => WelcomePage(),
        '/register': (context) => SignUpScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomePage(),
        '/chat': (context) => ChatScreen(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}
