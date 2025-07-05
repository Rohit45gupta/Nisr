import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:software_lab_assignment/main.dart';
import 'package:software_lab_assignment/views/screens/login_screen/reset_password.dart';
import 'package:software_lab_assignment/views/utils/color.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: VerifyScreen(),
    );
  }
}

class VerifyScreen extends StatelessWidget {
  final TextEditingController _pinController = TextEditingController();

  VerifyScreen({super.key});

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
              const SizedBox(height: 20),
              const Text(
                'FarmerEats',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: screenHeight * 0.10),
              const Text(
                'Verify OTP',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Row(
                children: [
                  const Text("Remember your password?  "),
                  Text(
                    "Login",
                    style: TextStyle(color: Color(appColor.buttonColor)),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.06,),
              Pinput(
                controller: _pinController, // Attach controller to get the value
                length: 5, // Number of digits in the PIN
                onChanged: (pin) {
                  print('Entered PIN: $pin'); // This will log the entered PIN
                },
                onCompleted: (pin) {
                  print('Completed PIN: $pin'); // This will log the full PIN when completed
                },
                defaultPinTheme: PinTheme(
                  width: 70,
                  height: 60,
                  textStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.04),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ResetPassword(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(appColor.buttonColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(33),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 60),
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              Center(
                child: InkWell(
                  child: const Text("Resent Code",
                      style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black,decoration: TextDecoration.underline)),
                  onTap: () {},
                ),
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
