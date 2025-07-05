import 'package:flutter/material.dart';
import 'package:software_lab_assignment/views/screens/signup_screen/business_hours_screen.dart';
import 'package:software_lab_assignment/views/utils/color.dart';


class SignupVerificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appColor = AppColor();
    return Scaffold(
      backgroundColor: Colors.white, // Light pink background
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 40),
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
                'Business Hours',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20), // Removed Expanded
              Text(
                'Choose the hours your farm is open for pickups. This will allow customers to order deliveries.',
                style: TextStyle(
                  fontSize: 16, // Reduced font size
                  fontWeight: FontWeight.normal, // Removed bold
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    Text("Attach proof of registration")  ,
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFE57373),
                    child: Center(
                      child: Icon(Icons.camera_alt_outlined,color: Colors.white,),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back_sharp, size: 33),
              onPressed: () {
                // Handle back action
              },
            ),
            ElevatedButton(
              onPressed: () {
                // Continue action
                Navigator.push(context, MaterialPageRoute(builder: (context) => BusinessHoursScreen(),));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(appColor.buttonColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 60),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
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
