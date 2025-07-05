import 'package:flutter/material.dart';

class StudentCustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final InputDecoration? decoration;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;

  const StudentCustomTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.decoration,
    this.keyboardType,
    this.validator,
    required this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      controller: controller,
      focusNode: focusNode,
      decoration: decoration,
      validator: validator,
      keyboardType: keyboardType,
    );
  }
}
