import 'package:flutter/material.dart';
import 'package:grocery_app/views/screens/auth/email_auth.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;

    // Add a 3-second delay before navigating to the next screen
    Future.delayed(const Duration(seconds: 3), () {
      // After 3 seconds, navigate to the next screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  EmailAuth()),
      );
    });

    return Scaffold(
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/splash_logo.png",
                height: screenHeight * 0.20,
                width: screenWidth * 0.28,
              ),
              const Text(
                "Grocery",
                style: TextStyle(color: Colors.orangeAccent, fontSize: 25),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

