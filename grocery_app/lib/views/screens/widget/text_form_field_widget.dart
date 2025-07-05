import 'package:flutter/material.dart';

// class TextFormFieldWidget extends StatelessWidget {
//   final String hintText;
//   final bool obscureText;
//   final TextEditingController controller;
//   final String? Function(String?)? validator;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//
//   const TextFormFieldWidget({
//     super.key,
//     required this.hintText,
//     required this.obscureText,
//     required this.controller,
//     this.validator,
//     this.prefixIcon,
//     this.suffixIcon,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: controller,
//       obscureText: obscureText,
//       validator: validator,
//       decoration: InputDecoration(
//         hintText: hintText,
//         prefixIcon: prefixIcon,
//         suffixIcon: suffixIcon,
//         // border: const OutlineInputBorder(),
//       ),
//     );
//   }
// }
// }

class TextFormFieldWidget extends StatelessWidget {
  final String? Function(String?)? validator;
  final String hintText;
  final TextEditingController controller;
  bool readOnly = false;
   TextFormFieldWidget({super.key, required this.validator, required this.hintText, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      readOnly: readOnly,
      decoration:  InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10)
          ),
          hintText: hintText
      ),
    );
  }
}
