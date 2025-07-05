import 'package:achyuta_erp/student/views/screens/home_screen/student_home_screen.dart';
import 'package:achyuta_erp/student/views/screens/main_screen/student_chat_screen.dart';
import 'package:achyuta_erp/student/views/screens/main_screen/student_dashboard_screen.dart';
import 'package:achyuta_erp/student/views/screens/main_screen/student_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class StudentMainScreen extends StatefulWidget {
  const StudentMainScreen({super.key});

  @override
  StudentMainScreenState createState() => StudentMainScreenState();
}

class StudentMainScreenState extends State<StudentMainScreen> {
  int selectedIndex = 0;

  final List<Widget> _screens = [
      StudentHomeScreen(),
      StudentDashboardScreen(),
      StudentChatScreen(),
      StudentProfileScreen()
  ];

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        currentIndex: selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Iconsax.home_2), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Iconsax.element_3), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Iconsax.message), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Iconsax.profile_circle), label: 'Profile'),
        ],
      ),
    );
  }
}
