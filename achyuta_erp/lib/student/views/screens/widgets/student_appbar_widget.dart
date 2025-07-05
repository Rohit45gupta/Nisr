import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentAppbarWidget extends StatelessWidget implements PreferredSizeWidget { // Implements PreferredSizeWidget
  final String appBarText;
  final void Function()? onPressed;
  const StudentAppbarWidget({super.key, required this.appBarText,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AppBar(  // Now returns only the AppBar
      backgroundColor: Colors.teal,
      title: Text(
        appBarText,
        style: GoogleFonts.poppins(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600),
      ),
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Colors.teal,
            border: Border.all(color: Colors.white, width: 1),
          ),
          child: IconButton(onPressed: onPressed, icon:  Icon(Icons.menu, color: Colors.white)),
        ),
      ),
      actions: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Colors.teal,
            border: Border.all(color: Colors.white, width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Icon(Icons.notifications, color: Colors.white),
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
