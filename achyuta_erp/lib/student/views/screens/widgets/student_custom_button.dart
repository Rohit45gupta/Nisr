import 'package:flutter/material.dart';

class StudentCustomButton extends StatelessWidget {
  final void Function() onPressed;
  final String text;
  final TextStyle? textStyle;
  final double? height;
  final Color? color;
  final ShapeBorder? shapeBorder;

  const StudentCustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.textStyle,
    this.height,
    this.color,
    this.shapeBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: SizedBox(
        width: double.infinity,
        child: MaterialButton(
          height: height,
          shape: shapeBorder,
          color: color,
          onPressed: onPressed,
          child: Text(
            text,
            style: textStyle,
          ),
        ),
      ),
    );
  }
}
