import 'package:achyuta_erp/student/controllers/splash_controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SplashController controller = Get.put(SplashController());

    return Scaffold(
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
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: controller.fadeAnimation,
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/images/app_logo.png",
                        height: 150,
                        width: 250,
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                CupertinoActivityIndicator(
                  color: Color(0xffff5270),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
