import 'package:flutter/material.dart';
import 'package:sqliteteacherdetailscrud/views/screen/profile_details.dart';
import 'package:sqliteteacherdetailscrud/views/screen/profile_details_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          // gradient: LinearGradient(
          //   // colors: [Colors.blue, Colors.purple],
          //   // begin: Alignment.topLeft,
          //   // end: Alignment.bottomRight,
          // ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.only(top: screenSize.height * 0.08), // Adjust as per requirement
                child: Text(
                  'Get Started',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenSize.height * 0.04, // Responsive text size
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),

              SizedBox(height: screenSize.height * 0.2),

              // Email TextField
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(   ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              SizedBox(height: screenSize.height * 0.02),

              // Password TextField with eye icon
              TextField(
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: const TextStyle(color: Colors.black),
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
              ),

              SizedBox(height: screenSize.height * 0.01),

              SizedBox(
                width: 90,
                // height: 90,
                child: TextButton(
                  onPressed: () {
                    // Forgot Password Action
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: screenSize.height * 0.02),

              // Login Button
              MaterialButton(
                height: 45,
                color: Colors.blueAccent,
                onPressed: () {
                  // Login action
                },
                child: const Text('Login',style: TextStyle(color: Colors.white),),
              ),

              SizedBox(height: screenSize.height * 0.2),

              // Create New Account Button
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileDetails(),));
                },
                child: const Text(
                  'Create New Account',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}