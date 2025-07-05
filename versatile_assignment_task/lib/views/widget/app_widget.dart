import 'package:flutter/material.dart';

class AppWidget {
  TextFormField textFormField({
    required String enterYour,
    required String hintText,
    required TextEditingController controller,
    TextInputType? inputType,
    String? Function(String?)? validator
  }) {
    return TextFormField(
      validator: validator,
      controller: controller,
      keyboardType: inputType,
      decoration: InputDecoration(
        labelText: enterYour,
        hintText: hintText,
        border: const OutlineInputBorder(),
      ),
    );
  }

  ElevatedButton customButton({
    required VoidCallback onPressed,
    required Widget widget,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        fixedSize: const Size(360, 50),
        backgroundColor: Colors.blueAccent,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        textStyle: const TextStyle(fontSize: 16),
      ),
      child: widget,
    );
  }
}
