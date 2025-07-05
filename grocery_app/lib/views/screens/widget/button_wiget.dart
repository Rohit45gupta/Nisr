import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final double width;
  final Color? color;

  const ButtonWidget({
    super.key,
    required this.color,
    required this.onPressed,
    required this.text,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 55,
      onPressed: onPressed,
      color: color,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.orangeAccent),
      ),
      child: Text("Signup",style: TextStyle(color: Colors.white,fontSize: 18),),
    );
  }
}
