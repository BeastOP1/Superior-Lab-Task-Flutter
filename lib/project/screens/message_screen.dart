import 'package:flutter/material.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.email_outlined, size: 80, color: Color(0xFF8A2373)),
            SizedBox(height: 10),
            Text("Messages", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Naye notifications yahan check karein", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}