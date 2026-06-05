

import 'dart:async';
import 'package:flutter/material.dart';

import 'OnboardingScreen.dart';

class SplashScreen extends StatefulWidget {
    const SplashScreen({super.key});
   @override

  State<SplashScreen> createState()=> _SplashScreenState();
}

 class _SplashScreenState extends State<SplashScreen>{
  @override
  void initState(){
    super.initState();
    Timer(const Duration(seconds: 3),(){
      Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (context)=>  OnboardingScreen()),
      );
  });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFF8B2072),
      body:Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                    'Asset/images/img.png',
                     height: 140,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Superior University",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "e-Learning Platform",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
          child: Column(
            children: [
              Text("Copyright © 2022 Superior University",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),),
              SizedBox(height: 4),
              Text(
                "All Right Reserved",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12),
              ),
            ],
          ),
          ),
        ],
      ),
    );
  }

 }