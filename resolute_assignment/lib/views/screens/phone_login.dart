import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:resolute_assignment/controllers/phone_controller.dart';
import 'package:resolute_assignment/views/widget/phone_number_field.dart';
import 'package:resolute_assignment/views/widget/signup_with_phone.dart';
import 'otp_verification_screen.dart';

class PhoneLogin extends StatelessWidget {
  const PhoneLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final PhoneAuthController phoneAuthController = Get.put(PhoneAuthController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SvgPicture.asset(
              "assets/images/signup-vector.svg",
              height: MediaQuery.of(context).size.height / 2,
            ),
            Text(
              "Login to your Account",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 24.0),
            ),
            PhoneNumberField(), // No need to use Obx here
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
              child: SignupWithPhone(
                name: "Sign in",
                onPressed: () {
                  phoneAuthController.sendVerificationCode();
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Verification()));
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? "),
                TextButton(
                  onPressed: () {
                    // Navigate to Sign Up
                  },
                  child: Text(
                    "Sign up",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Theme.of(context).primaryColor),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
