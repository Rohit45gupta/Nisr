import 'package:achyuta_erp/parent/view/screen/home_screen/parent_home_screen.dart';
import 'package:achyuta_erp/parent/view/screen/main_screen/parent_notification_screen.dart';
import 'package:achyuta_erp/parent/view/screen/main_screen/parent_dashboard_screen.dart';
import 'package:achyuta_erp/parent/view/screen/main_screen/parent_profile_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ParentMainScreen extends StatefulWidget {
  const ParentMainScreen({super.key});

  @override
  ParentMainScreenState createState() => ParentMainScreenState();
}

class ParentMainScreenState extends State<ParentMainScreen> {
  int selectedIndex = 0;

  final List<Widget> _screens = [
    ParentStoryScreen(),
    ParentHomeScreen(),
    ParentDashboardScreen(),
    ParentNotificationScreen(),
    ParentProfileScreen(),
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
          BottomNavigationBarItem(icon: Icon(Iconsax.story), label: 'Story'),
          BottomNavigationBarItem(icon: Icon(Iconsax.home_2), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Iconsax.element_3), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.chat_bubble_2), label: 'Notification'),
          BottomNavigationBarItem(icon: Icon(Iconsax.profile_circle), label: 'Profile'),
        ],
      ),
    );
  }
}

class ParentStoryScreen extends StatelessWidget {
  const ParentStoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Coming Soon Under Production")
          ],
        ),
      ),
    );
  }
}

