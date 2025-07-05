import 'package:achyuta_erp/student/views/screens/auth/student_auth_screen.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SplashController extends GetxController with SingleGetTickerProviderMixin {
  late AnimationController animationController;
  late Animation<double> fadeAnimation;

  // Handle the animation and navigation
  @override
  void onInit() {
    super.onInit();

    // Initialize the animation controller
    animationController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..forward();

    // Set up fade animation
    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeInOut,
      ),
    );

    Future.delayed(Duration(seconds: 3), () {
      Get.offAll(() => StudentAuthScreen());
    });
  }

  @override
  void onClose() {
    animationController.dispose(); // Dispose of the animation controller when done
    super.onClose();
  }
}
