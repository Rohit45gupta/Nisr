import 'package:flutter/material.dart';
import 'package:software_lab_assignment/views/utils/color.dart';


class SignupConfirmation extends StatelessWidget {
  const SignupConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
  var screenHeight = MediaQuery.of(context).size.height;
    var appColor = AppColor();
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // This will space the content between the top and bottom
        children: [
          // Upper part: centered content (image, text)
          Expanded(
            flex: 1,
            child: Center(  // Centering the content
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset("assets/images/confirm_img.png", height: 110, width: 110),
                    SizedBox(height: 10),
                    Text("You’re all done!", style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text(
                      "Hang tight! We are currently reviewing your account and will follow up "
                          "with you in 2-3 business days. In the meantime, you can setup your inventory.",
                      style: TextStyle(fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Color(appColor.buttonColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16), // No horizontal padding, it will be handled by SizedBox
                  ),
                  child: Text(
                    'Got it!',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
