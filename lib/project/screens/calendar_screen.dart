import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month_outlined, size: 80, color: Color(0xFF8A2373)),
            SizedBox(height: 10),
            Text("Schedule", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Apni classes ka time table check karein", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}