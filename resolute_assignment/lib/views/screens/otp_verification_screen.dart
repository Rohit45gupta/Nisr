import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:resolute_assignment/controllers/phone_controller.dart';
import 'package:resolute_assignment/views/widget/colors.dart';
import 'package:resolute_assignment/views/widget/signup_with_phone.dart';
import 'package:get/get.dart';
import 'phone_login.dart';

class Verification extends StatelessWidget {
  const Verification({super.key});

  @override
  Widget build(BuildContext context) {
    final PhoneAuthController phoneAuthController = Get.find<PhoneAuthController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PhoneLogin()),
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
          ),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: Obx(()=> Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Code has been sent to ${phoneAuthController.phoneNumber.value}",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 40,
                ),
                Pinput(
                  length: 6,
                  showCursor: true,
                  pinAnimationType: PinAnimationType.slide,
                  keyboardType: TextInputType.number,
                  defaultPinTheme: PinTheme(
                    decoration: BoxDecoration(
                      color: ColorSys.kSecondary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 50,
                    width: 50,
                  ),
                  onCompleted: (pin) {
                    phoneAuthController.setVerificationCode(pin);
                    phoneAuthController.verifyCode();
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    !phoneAuthController.isCodeSent.value ? const Text("Resend code in") : Container(),
                    TextButton(
                      onPressed: () {
                        if (phoneAuthController.isCodeSent.value) {
                          phoneAuthController.sendVerificationCode();
                        }
                      },
                      child: Obx(() => Text(
                        !phoneAuthController.isCodeSent.value
                            ? 'Resend code in ${phoneAuthController.secondsRemaining}'
                            : "Resend code",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).primaryColor),
                      )),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                // Obx(() =>
                    SignupWithPhone(
                  name: "Verify",
                  onPressed: () {
                    phoneAuthController.verifyCode();
                  },
                )
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
