import 'package:flutter/material.dart';
import 'package:software_lab_assignment/main.dart';
import 'package:software_lab_assignment/views/screens/login_screen/verify_screen.dart';
import 'package:software_lab_assignment/views/utils/color.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ForgotScreen(),
    );
  }
}


class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var appColor = AppColor();
    var screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white, // Light pink background
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                'FarmerEats',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: screenHeight * 0.10),
              Text(
                'Forgot Password?',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              Row(
                children: [
                  const Text("Remember your password?  "),
                  Text("Login",style: TextStyle(color: Color(appColor.buttonColor)),),
                ],
              ),

              SizedBox(height: screenHeight * 0.06),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomTextField(
                  icon: Icons.call_outlined,
                  hintText: 'Phone Number',
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              // CustomTextField(
              //   icon: Icons.lock_outline,
              //   hintText: 'Password',
              //   isPassword: true,
              // ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => VerifyScreen(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(appColor.buttonColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(33),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 60),
                  ),
                  child: Text(
                    'Send Code',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),

              // SizedBox(height: 30),
              // Center(child: Text("or login with",style: TextStyle(color: Colors.grey),)),
              // SizedBox(height: 30),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     SocialIconButton('assets/images/google_img.png'),
              //     const SizedBox(width: 20),
              //     SocialIconButton('assets/images/apple_img.png'),
              //     const SizedBox(width: 20),
              //     SocialIconButton('assets/images/facebook_img.png'),
              //   ],
              // ),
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
          border: Border.all(width: 0.25, color: Colors.grey),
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
