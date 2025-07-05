import 'package:flutter/material.dart';
import 'call_screen.dart';
import 'map_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  final User? user = FirebaseAuth.instance.currentUser;
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Column(
        children: [
          Text('Name: ${user?.displayName ?? "N/A"}'),
          Text('Email: ${user?.email ?? "N/A"}'),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MapScreen()),
              );
            },
            child: const Text('View Location'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CallPage()),
              );
            },
            child: const Text('Start Call'),
          ),
        ],
      ),
    );
  }
}
