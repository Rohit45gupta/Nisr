
import 'package:achyuta_erp/parent/view/screen/home_screen/parent_subject_screen.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_appbar_widget.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_drawer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class ParentHomeScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> menuItems = [


    {'title': 'Subject', 'icon': Icons.menu_book, 'color': Colors.pink},
    {'title': 'Class\nRoutine', 'icon': Iconsax.calendar, 'color': Colors.purple},
    {'title': 'Exam\nRoutine', 'icon': Iconsax.clipboard_text, 'color': Colors.blue},
    {'title': 'Marksheet', 'icon': Iconsax.document_text, 'color': Colors.grey},
    {'title': 'Attendance', 'icon': Iconsax.calendar_tick, 'color': Colors.blue},
    {'title': 'Fees', 'icon': Iconsax.money, 'color': Colors.teal},
    {'title': 'Online\nExam', 'icon': Iconsax.note, 'color': Colors.green},
    {'title': 'Student\nInfo', 'icon': Iconsax.profile_circle, 'color': Colors.green},
    {'title': 'Events', 'icon': Iconsax.calendar_2, 'color': Colors.green},
    {'title': 'Student\nHomework', 'icon': Icons.menu_book, 'color': Colors.green},
    {'title': 'Library', 'icon': Iconsax.music_library_2, 'color': Colors.green},
  ];

  final List<String> imageList = [
    'assets/images/image_slider1.png',
    'assets/images/image_slider2.png',
    'assets/images/image_slider3.png',
  ];

  ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: ParentCustomDrawer(),
      appBar: ParentAppbarWidget(
        appBarText: "Home",
        onPressed: () {
          scaffoldKey.currentState?.openDrawer();
        },
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'assets/images/app_background_image.jpg',
            fit: BoxFit.cover,
          ),
          ListView(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CarouselSlider(
                      options: CarouselOptions(
                        autoPlay: true,
                        enlargeCenterPage: true,
                        aspectRatio: 16 / 9,
                        viewportFraction: 1.0,
                        height: 200,
                      ),
                      items: imageList.map((imagePath) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Container(
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                  image: AssetImage(imagePath),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0,left: 3,right: 3),
                      child:  Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap:(){
                                  Get.to(()=>ParentSubjectScreen());
                                },
                                  child: customCardWidget(icon: Icons.menu_book, iconsColor: Colors.pink, textColor: Colors.pink, title: "Subject")),
                              customCardWidget(icon: Iconsax.calendar, iconsColor: Colors.purple, textColor: Colors.purple, title: "Class\nRoutine"),
                              customCardWidget(icon: Iconsax.clipboard_text, iconsColor:  Color(0xff7448a9), textColor:  Color(0xff7448a9), title: "Exam\nRoutine"),
                            ],
                          ),
                          SizedBox(height: 15,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              customCardWidget(icon: Iconsax.document_text, iconsColor: Color(0xff4b5199), textColor: Color(0xff4b5199), title: "Marksheet"),
                              customCardWidget(icon: Iconsax.calendar_tick, iconsColor: Color(0xff108de2), textColor: Color(0xff108de2), title: "Attendance"),
                              customCardWidget(icon: Iconsax.money, iconsColor: Color(0xff0cacf2), textColor: Color(0xff0cacf2), title: "Fees"),
                            ],
                          ),
                          SizedBox(height: 15,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              customCardWidget(icon: Iconsax.note, iconsColor: Color(0xff02c3d8), textColor: Color(0xff02c3d8), title: "Online\nExam"),
                              customCardWidget(icon: Iconsax.profile_circle, iconsColor: Color(0xff009b7b), textColor: Color(0xff009b7b), title: "Student\nInfo"),
                              customCardWidget(icon: Iconsax.calendar_2, iconsColor: Color(0xff02b341), textColor: Color(0xff02b341), title: "Events"),
                            ],
                          ),
                          SizedBox(height: 15,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              customCardWidget(icon: Icons.menu_book, iconsColor: Color(0xff8bc24a), textColor: Color(0xff8bc24a), title: "Student\nHomework"),
                              SizedBox(width: 39,),
                              customCardWidget(icon: Iconsax.music_library_2, iconsColor: Color(0xffcddc39), textColor: Color(0xffcddc39), title: "Library"),
                            ],
                          ),
                        ],
                      ),
                      // GridView.builder(
                      //   shrinkWrap: true,
                      //   physics: NeverScrollableScrollPhysics(),
                      //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      //     crossAxisCount: 3,
                      //     crossAxisSpacing: 8,
                      //     mainAxisSpacing: 8,
                      //   ),
                      //   itemCount: menuItems.length,
                      //   itemBuilder: (context, index) {
                      //     return InkWell(
                      //       onTap: () {
                      //         if (index == 0) {
                      //           Get.to(() => SubjectScreen());
                      //         }
                      //       },
                      //       child: Card(
                      //         color: Colors.white,
                      //         elevation: 1,
                      //         shape: RoundedRectangleBorder(
                      //             borderRadius: BorderRadius.circular(10)),
                      //         child: Column(
                      //           mainAxisAlignment: MainAxisAlignment.center,
                      //           children: [
                      //             Icon(menuItems[index]['icon'], size: 40, color: menuItems[index]['color']),
                      //             SizedBox(height: 5),
                      //             Text(menuItems[index]['title'], textAlign: TextAlign.center,
                      //               style: GoogleFonts.poppins(
                      //                   color: menuItems[index]['textColor'],
                      //                   fontSize: 14,
                      //                   fontWeight: FontWeight.w500),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     );
                      //   },
                      // ),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget customCardWidget({required IconData icon, required Color iconsColor,
    required Color textColor, required String title}) {
    return Container(
      height: 105,
      width: 105,
      decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
      // elevation: 1,
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: iconsColor),
          SizedBox(height: 4),
          Text(title, textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: textColor, fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
