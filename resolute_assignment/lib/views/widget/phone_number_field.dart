import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:resolute_assignment/controllers/phone_controller.dart';
import 'package:resolute_assignment/views/widget/colors.dart';

class PhoneNumberField extends StatelessWidget {
  const PhoneNumberField({super.key});

  @override
  Widget build(BuildContext context) {
    final PhoneAuthController phoneAuthController = Get.find<PhoneAuthController>();

    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width / 20),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          border: Border.all(width: 0.1, color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
          color: ColorSys.kSecondary,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 10),
            SizedBox(width: 40, child: Text("+91")),
            const Text("|", style: TextStyle(fontSize: 32, color: Colors.grey)),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                onChanged: (value) {
                  phoneAuthController.setPhoneNumber(value);
                },
                inputFormatters: [LengthLimitingTextInputFormatter(10)],
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Enter Phone Number",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
