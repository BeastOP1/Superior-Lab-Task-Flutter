import 'package:flutter/material.dart';
import 'package:hassan_farooq_siddiqi/task5/screens/AdminHomeScreen.dart';
import 'package:hassan_farooq_siddiqi/task5/screens/AdminLogInScreen.dart';
import 'package:hassan_farooq_siddiqi/task5/screens/LogInScreen.dart';
import 'package:hassan_farooq_siddiqi/task5/screens/SignUpScreen.dart';
import 'package:hassan_farooq_siddiqi/task5/screens/SplashScreen.dart';
import 'package:hassan_farooq_siddiqi/task5/screens/UserHomeScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Authentication App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Splashscreen(),
        '/login': (context) =>  LogInScreen(),
        '/signup': (context) =>  SignUpScreen(),
        '/adminLogin': (context) => AdminLoginScreen(),
        '/userHome': (context) => const UserHomeScreen(),
        '/adminHome': (context) => const AdminHomeScreen(),
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}