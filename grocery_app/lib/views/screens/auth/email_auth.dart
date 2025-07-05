import 'package:flutter/material.dart';
import 'package:grocery_app/views/screens/widget/button_wiget.dart';
import 'package:grocery_app/views/screens/widget/text_form_field_widget.dart';

import '../home_screen/home_screen.dart';

class EmailAuth extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  // final GlobalKey<FormState> key = GlobalKey<FormState>(); // Ensure this key is unique

  EmailAuth({super.key});

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;  // Correct this to screenWidth (height was used mistakenly)
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.15),
            const Text(
              "Signup Screen",
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold,color: Colors.orangeAccent),
            ),
            SizedBox(height: screenHeight * 0.06),
            CircleAvatar(radius: 60, child: Icon(Icons.add_a_photo_outlined, size: 50)),
            SizedBox(height: screenHeight * 0.06),
            TextFormFieldWidget(
              controller: emailController,
              hintText: "Enter your email",
              validator: (p0) {
                if (p0!.isEmpty) {
                  return "Please Enter your email";
                } else {
                  return null;
                }
              },
            ),
            SizedBox(height: screenHeight * 0.02),
            TextFormFieldWidget(
              controller: passwordController,
              hintText: "Enter your password",
              validator: (p0) {
                if (p0!.isEmpty) {
                  return "Please Enter your password";
                } else {
                  return null;
                }
              },
            ),
            // SizedBox(height: screenHeight * 0.05),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 18.0, left: 8, right: 8),
        child: ButtonWidget(
          color: Colors.orangeAccent,
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
            // if (key.currentState!.validate()) {
            //
            // }
          },
          text: "Signup",
        )
        ,
      ),
    );
  }

  Widget textEditField(
      {TextEditingController? controller,
        String? Function(String?)? validator,
        bool readOnly = false,
        String? hintText}) {
    return TextFormField(
      controller: controller,
      validator: validator,
      readOnly: readOnly,
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10)
          ),
          hintText: hintText
      ),
    );
  }
}
