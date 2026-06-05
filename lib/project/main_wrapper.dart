import 'package:flutter/material.dart';
// Aapke imports bilkul sahi hain
import 'components/custom_bottom_bar.dart';
import 'screens/home_screen.dart';
import 'screens/course_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/message_screen.dart';
import 'screens/profile_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  // Saari screens ki list
  final List<Widget> _screens = [
    const HomeScreen(),
    const CourseScreen(),
    const CalendarScreen(),
    const MessageScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. extendBody ko true rakha hai taake content bar ke niche se guzre
      extendBody: true,

      // 2. Background color image ke mutabiq halka sa purple/grey
      backgroundColor: const Color(0xFFF7F2F7),

      // 3. IndexedStack use kiya hai taake screen change karte waat state save rahe
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      // 4. BOTTOM BAR SECTION (With Floating Logic)
      bottomNavigationBar: Padding(

        padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
        child: CustomBottomBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}