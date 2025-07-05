import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:software_lab_assignment/views/screens/signup_screen/signup_verification_screen.dart';
import 'package:software_lab_assignment/views/utils/color.dart';

class FarmInfoScreen extends StatefulWidget {
  @override
  State<FarmInfoScreen> createState() => _FarmInfoScreenState();
}

class _FarmInfoScreenState extends State<FarmInfoScreen> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    var appColor = AppColor();
    return Scaffold(
      backgroundColor: Colors.white, // Light pink background
      body: SingleChildScrollView(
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
                'Signup 2 of 4',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Farm Info',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 40),
              CustomTextField(
                icon: Icons.local_offer_outlined,
                hintText: 'Business Name',
              ),
              SizedBox(height: 10),
              CustomTextField(
                icon: Icons.emoji_emotions_outlined,
                hintText: 'Informal Name',
              ),
              SizedBox(height: 10),
              CustomTextField(
                icon: Icons.home_outlined,
                hintText: 'Street Address',
              ),
              SizedBox(height: 10),
              CustomTextField(
                icon: Icons.place_outlined,
                hintText: 'City',
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: "State",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                      value: selectedValue,
                      onChanged: (newValue) {
                        setState(() {
                          selectedValue = newValue;
                        });
                      },
                      items: <String>['Bihar', 'Odisha', 'UP', 'Delhi', 'Kolkata']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(width: 15),
                  Flexible(
                    flex: 1,
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "Enter Zipcode",
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40), // Adjust the height here as necessary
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
                Navigator.push(context, MaterialPageRoute(builder: (context) => SignupVerificationScreen(),));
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
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final IconData? icon;
  final String hintText;
  final bool isPassword;

  CustomTextField({
    this.icon,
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
