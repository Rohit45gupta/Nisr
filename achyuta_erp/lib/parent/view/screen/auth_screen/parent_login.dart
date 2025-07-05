import 'package:achyuta_erp/parent/view/screen/main_screen/parent_main_screen.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_button.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentSignInScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  ParentSignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      // backgroundColor: Color(0xffeef2f4)
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/app_background_image.jpg',
              fit: BoxFit.cover,
            ),
            SingleChildScrollView(
              physics: NeverScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(top: 70.0,right: 20,left: 14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(onPressed: (){
                            Get.back();
                          }, icon: Icon(Icons.arrow_back_ios, color: Colors.black)
                          ),
                          SizedBox(width: 1),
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
                    SizedBox(height: height * 0.035), // Space between texts

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: Text("Email Phone",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                    ),
                    SizedBox(height: 10,),
                    ParentCustomTextField(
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
                    ParentCustomTextField(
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
                    // Login Button

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: (){}, child: Text("Forgot Password",
                          style: TextStyle(color: Color(0xff007e7f),letterSpacing:1,),))
                      ],
                    ),
                    SizedBox(height: height * 0.040,),
                    ParentCustomButton(
                      shapeBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide.none),
                      text: "LOGIN",textStyle:TextStyle(color: Colors.white,fontSize: 16),
                      height: 60,color: Color(0xff007e7f), onPressed: (){
                      Get.offAll(()=>ParentMainScreen());
                    },
                    )
                  ],
                ),
              ),
            ),
          ],
        )
    );
  }
}
