import 'package:achyuta_erp/admin/view/screen/auth_screen/admin_signin_screen.dart';
import 'package:achyuta_erp/parent/view/screen/auth_screen/parent_login.dart';
import 'package:achyuta_erp/student/views/screens/auth/student_login_screen.dart';
import 'package:achyuta_erp/student/views/screens/widgets/student_custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentAuthScreen extends StatelessWidget {
  const StudentAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'assets/images/app_background_image.jpg',
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: 180),
                Image.asset(
                  "assets/images/app_logo.png",
                  height: 150,
                  width: 250,
                ),
                SizedBox(height: 50,),
                StudentCustomButton(
                  text: "Login as admin",
                  textStyle: TextStyle(color: Colors.white,fontSize: 18),
                  color: Color(0xff007e7f),
                  height: 55,
                  shapeBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide.none),
                  onPressed: () {
                    Get.to(()=> AdminSignInScreen());

                  },
                ),
                SizedBox(height: 25,),
                StudentCustomButton(
                  text: "Login as student",
                  textStyle: TextStyle(color: Colors.white,fontSize: 18),
                  color: Color(0xff007e7f),
                  height: 55,
                  shapeBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide.none),
                  onPressed: () {
                    Get.to(()=>StudentSignInScreen());
                  },
                ),
                SizedBox(height: 25,),
                StudentCustomButton(
                  text: "Login as parent",
                  textStyle: TextStyle(color: Colors.white,fontSize: 18),
                  color: Color(0xff007e7f),
                  height: 55,
                  shapeBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide.none),
                  onPressed: () {
                    Get.to(()=>ParentSignInScreen());

                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
