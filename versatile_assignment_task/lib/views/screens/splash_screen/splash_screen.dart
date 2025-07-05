import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:versatile_assignment_task/views/screens/patient_screen/patient_list_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
       Get.offAll(PatientListScreen());
    },);
  }
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: SizedBox(
          width: 400,
          height: 50,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Text(
                  "Versatile Prime",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 9,
                child: Text(
                  "Infosoft PVT. LTD.",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 27,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
