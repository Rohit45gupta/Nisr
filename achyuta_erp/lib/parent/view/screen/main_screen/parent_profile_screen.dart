import 'package:achyuta_erp/parent/view/screen/widgets/parent_appbar_widget.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_button.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_drawer.dart';
import 'package:flutter/material.dart';

class ParentProfileScreen extends StatelessWidget {
  const ParentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      drawer: ParentCustomDrawer(),
      appBar: ParentAppbarWidget(appBarText: "Profile",
        onPressed: () {
          scaffoldKey.currentState?.openDrawer();
        },),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/app_background_image.jpg',
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 60.0, vertical: 68),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/images/app_logo.png",
                            height: 110,
                            width: 60,
                          ),
                          SizedBox(width: 45),
                          Column(
                            children: [
                              Text("Parent"),
                              Divider(height: 1, color: Colors.white),
                              Row(
                                children: [
                                  Text("Class:One"),
                                  Text("|"),
                                  Text("Section:A"),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          card(leadingText: "Class:", trailingText: "One"),
                          SizedBox(height: 5),
                          card(leadingText: "Student Id:", trailingText: "1"),
                          SizedBox(height: 5),
                          card(leadingText: "Roll:", trailingText: "One"),
                          SizedBox(height: 5),
                          card(leadingText: "Blood_Group:", trailingText: "D"),
                          SizedBox(height: 5),
                          card(leadingText: "Gender:", trailingText: "Male"),
                          SizedBox(height: 5),
                          card(leadingText: "Date of birth:", trailingText: "31/01/1010"),
                        ],
                      ),
                    ),
                  ),
                ),
                // SizedBox(height: 14),
                // ParentCustomButton(
                //   height: 50,
                //   shapeBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(6), borderSide: BorderSide.none),
                //   color: Colors.red,
                //   text: "Delete",
                //   textStyle: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.normal),
                //   onPressed: () {},
                // ),
                // SizedBox(height: 82,)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget card({required String leadingText, required String trailingText}) {
    return Card(
      shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5), borderSide: BorderSide.none),
      child: Padding(
        padding: const EdgeInsets.all(17.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(leadingText, style: TextStyle(fontSize: 15)),
            Text(trailingText, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
