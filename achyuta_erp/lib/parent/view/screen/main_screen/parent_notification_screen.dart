import 'package:achyuta_erp/parent/view/screen/widgets/parent_appbar_widget.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_drawer.dart';
import 'package:flutter/material.dart';

class ParentNotificationScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  ParentNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      drawer: ParentCustomDrawer(),
      appBar: ParentAppbarWidget(
          appBarText: "Notification",
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          }),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/app_background_image.jpg",
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                SizedBox(
                  height: 15,
                ),
                notificationCard(
                  title: "Eid e-Milad-un Nabi",
                  description:
                      "Sunni Muslims observe the Prophet Muhammed’s (also known as Mohammed or Muhammad) birthday on the 12th day of Rabi’ al-awwal, the third month of the Islamic calendar...",
                  date: "11/11/11",
                  days: "7 days",
                ),
                notificationCard(
                  title: "New School Policy",
                  description:
                      "Dear parents, the school has updated the holiday policy. Please check the official website for more details regarding the upcoming vacation schedule...",
                  date: "12/11/11",
                  days: "5 days",
                ),
                notificationCard(
                  title: "Annual Sports Meet",
                  description:
                      "We are delighted to invite you to our school's annual sports meet. The event will feature various sports competitions and fun activities for all students...",
                  date: "15/11/11",
                  days: "3 days",
                ),
                notificationCard(
                  title: "PTM Scheduled",
                  description:
                      "Parents-Teacher Meeting (PTM) is scheduled for this weekend. Please make sure to attend and discuss your child’s academic progress...",
                  date: "18/11/11",
                  days: "1 day",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
  Widget notificationCard({required String title,required String description, required String date, required String days,}) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.notifications, color: Colors.black),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(description,
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text(days,
                        style: TextStyle(fontSize: 14, color: Colors.teal),
                      ),
                      SizedBox(width: 10),
                      Text(date,
                        style: TextStyle(fontSize: 14, color: Colors.teal),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

