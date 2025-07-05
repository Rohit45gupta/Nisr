import 'package:achyuta_erp/admin/view/screen/widgets/admin_custom_drawer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class AdminHomeScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: AdminCustomDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: Colors.teal,
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: IconButton(onPressed: (){
              scaffoldKey.currentState?.openDrawer();
            }, icon:  Icon(Icons.menu, color: Colors.white)),
          ),
        ),
        title: Text('Admin Dashboard', style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        elevation: 5,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/app_background_image.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0, left: 3, right: 3),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              customCardWidget(
                                icon: Icons.menu_book,
                                iconsColor: Colors.pink,
                                textColor: Colors.pink,
                                title: "Student Info",
                              ),
                              customCardWidget(
                                icon: Iconsax.calendar,
                                iconsColor: Colors.purple,
                                textColor: Colors.purple,
                                title: "Attendance",
                              ),
                              customCardWidget(
                                icon: Iconsax.clipboard_text,
                                iconsColor: Color(0xff7448a9),
                                textColor: Color(0xff7448a9),
                                title: "Fee",
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              customCardWidget(
                                icon: Iconsax.document_text,
                                iconsColor: Color(0xff4b5199),
                                textColor: Color(0xff4b5199),
                                title: "HomeWork",
                              ),
                              customCardWidget(
                                icon: Iconsax.calendar_tick,
                                iconsColor: Color(0xff108de2),
                                textColor: Color(0xff108de2),
                                title: "Communication",
                              ),
                              customCardWidget(
                                icon: Iconsax.money,
                                iconsColor: Color(0xff0cacf2),
                                textColor: Color(0xff0cacf2),
                                title: "Live Class",
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              customCardWidget(
                                icon: Iconsax.note,
                                iconsColor: Color(0xff02c3d8),
                                textColor: Color(0xff02c3d8),
                                title: "Report Card",
                              ),
                              customCardWidget(
                                icon: Iconsax.profile_circle,
                                iconsColor: Color(0xff009b7b),
                                textColor: Color(0xff009b7b),
                                title: "Website",
                              ),
                              customCardWidget(
                                icon: Iconsax.calendar_2,
                                iconsColor: Color(0xff02b341),
                                textColor: Color(0xff02b341),
                                title: "Gallery",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget customCardWidget({
    required IconData icon,
    required Color iconsColor,
    required Color textColor,
    required String title,
  }) {
    return Container(
      height: 120,
      width: 105,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: iconsColor),
          SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
