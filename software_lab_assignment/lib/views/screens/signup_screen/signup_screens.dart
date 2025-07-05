import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:software_lab_assignment/views/utils/color.dart';

import 'farm_info_screen.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appColor = AppColor();
    return Scaffold(
      backgroundColor: Colors.white, // Light pink background
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                'FarmerEats',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Signup 1 of 4',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconButton('assets/images/google_img.png'),
                  const SizedBox(width: 20),
                  SocialIconButton('assets/images/apple_img.png'),
                  const SizedBox(width: 20),
                  SocialIconButton('assets/images/facebook_img.png'),
                ],
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'or signup with',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                icon: Icons.person_outline,
                hintText: 'Full Name',
              ),
              CustomTextField(
                icon: Icons.email_outlined,
                hintText: 'Email Address',
              ),
              CustomTextField(
                icon: Icons.phone_outlined,
                hintText: 'Phone Number',
              ),
              CustomTextField(
                icon: Icons.lock_outline,
                hintText: 'Password',
                isPassword: true,
              ),
              CustomTextField(
                icon: Icons.lock_outline,
                hintText: 'Re-enter Password',
                isPassword: true,
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => FarmInfoScreen(),));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(appColor.buttonColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 60),
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SocialIconButton extends StatelessWidget {
  final String iconPath;

  SocialIconButton(this.iconPath);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
          border: Border.all(width: 1, color: Colors.grey),
          borderRadius: BorderRadius.circular(50)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          iconPath,
          height: 30,
          width: 30,
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final IconData icon;
  final String hintText;
  final bool isPassword;

  CustomTextField({
    required this.icon,
    required this.hintText,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: hintText,
          filled: true,
          fillColor: Color(0xFFF5F5F5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
