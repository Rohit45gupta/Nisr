import 'package:achyuta_erp/student/views/screens/main_screen/student_main_screen.dart';
import 'package:achyuta_erp/student/views/screens/widgets/student_custom_button.dart';
import 'package:achyuta_erp/student/views/screens/widgets/student_custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentSignInScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  StudentSignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0xffeef2f4),
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.only(top: 70.0,right: 20,left: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Row(
                  children: [
                    IconButton(onPressed: (){
                      Get.back();
                    }, icon: Icon(Icons.arrow_back_ios, color: Colors.black)
                    ),
                    SizedBox(width: 5),
                    Text(
                      "Log In",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 32,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.075,),
              Text(
                "Welcome Back! Let's sign in to continue.",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  letterSpacing: 1
                ),
              ),
              SizedBox(height: height * 0.035),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                child: Text("Email Phone",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
              ),
              SizedBox(height: 10,),
              StudentCustomTextField(
                controller: emailController,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Color(0xff007e7f))),
                  hintText: "Achyuta@gmail.com",
                  hintStyle: TextStyle(color: Colors.black),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ), obscureText: false,
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                child: Text("Password",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
              ),
              SizedBox(height: 10,),
              StudentCustomTextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xff007e7f))),
                  hintText: "*********",
                  hintStyle: TextStyle(color: Colors.black),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: (){}, child: Text("Forgot Password",
                    style: TextStyle(color: Color(0xff007e7f),letterSpacing:1,),))
                ],
              ),
              SizedBox(height: height * 0.040,),
              StudentCustomButton(
               shapeBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                   borderSide: BorderSide.none),
                text: "LOGIN",textStyle:TextStyle(color: Colors.white,fontSize: 16),
                height: 60,color: Color(0xff007e7f),
                onPressed: (){
                 Get.offAll(()=>StudentMainScreen());
                },)
            ],
          ),
        ),
      ),
    );
  }
}
