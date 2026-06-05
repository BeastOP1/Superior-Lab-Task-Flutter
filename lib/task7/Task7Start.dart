
import 'package:flutter/material.dart';
import 'package:hassan_farooq_siddiqi/task7/screens/home_screen.dart';
import 'package:hassan_farooq_siddiqi/task7/screens/about_us_screen.dart';
import 'package:hassan_farooq_siddiqi/task7/screens/help_screen.dart';
import 'package:hassan_farooq_siddiqi/task7/screens/setting_screen.dart';

void main(){

  runApp(Task7Start());
}


class Task7Start extends StatelessWidget {
  const Task7Start({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/home',
      routes: {
        '/home' : (context) => HomeScreen(),
        '/setting' :(context)=> SettingScreen(),
        '/help' :(context)=> HelpScreen(),
        '/about' :(context)=> AboutUsScreen(),
      },
      color: Colors.white,
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),

    );
  }
}
