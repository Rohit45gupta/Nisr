import 'dart:async';

import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:resolute_assignment/views/screens/profile_screen.dart';

class PhoneAuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  RxString phoneNumber = ''.obs;
  RxString verificationId = ''.obs;
  RxBool isCodeSent = false.obs;
  RxString verificationCode = ''.obs;
  RxBool isLoading = false.obs;

  var secondsRemaining = 30.obs;
  var enableResend = false.obs;
  Timer? timer;

  void setPhoneNumber(String number) {
    phoneNumber.value = number;
  }

  Future<void> sendVerificationCode() async {
    isLoading.value = true;
    await _auth.verifyPhoneNumber(
      phoneNumber:"+91 ${phoneNumber.value}",
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        isLoading.value = false;
        Get.snackbar('Success', 'Phone number verified automatically');
      },
      verificationFailed: (FirebaseAuthException e) {
        isLoading.value = false;
        Get.snackbar('Error', e.message ?? 'An error occurred');
      },
      codeSent: (String verId, int? resendToken) {
        verificationId.value = verId;
        isCodeSent.value = true;
        isLoading.value = false;
        Get.snackbar('Code Sent', 'Verification code has been sent');
      },
      codeAutoRetrievalTimeout: (String verId) {
        verificationId.value = verId;
        isLoading.value = false;
      },
    );
  }

  Future<void> verifyCode() async {
    if (verificationCode.value.length != 6) {
      Get.snackbar('Error', 'Please enter a valid 6-digit code');
      return;
    }

    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: verificationCode.value,
      );

      await _auth.signInWithCredential(credential);
      Get.snackbar('Success', 'Phone number verified');
      Get.to(ProfilePage());
      // Navigate to the next screen or perform other actions
    } catch (e) {
      Get.snackbar('Error', 'Invalid verification code');
    }
  }

  void setVerificationCode(String code) {
    verificationCode.value = code;
  }


  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (secondsRemaining.value != 0) {
        secondsRemaining.value--;
      } else {
        enableResend.value = true;
        timer.cancel();
      }
    });
  }

  // void verifyOtp(String otp) {
  //   // Implement OTP verification logic here
  // }

  void resendCode() {
    if (enableResend.value) {
      // Implement resend OTP logic here
      secondsRemaining.value = 30;
      enableResend.value = false;
      startTimer();
    }
  }
}
