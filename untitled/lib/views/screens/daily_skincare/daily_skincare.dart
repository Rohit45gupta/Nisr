// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class DailySkinCareScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 6.0),
//             child: Center(child: Text("Daily Skincare", style: Theme.of(context).textTheme.headlineSmall)),
//           ),
//           ListTile(
//             leading: Container(
//               decoration: BoxDecoration(
//                 color: Color(0xfff2e6ea),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               height: 45,
//               width: 45,
//               child: Icon(Icons.check),
//             ),
//             title: Text("Cleanser"),
//             subtitle: Text(
//               "Cetaphil Gentle Skin Cleanser",
//               style: TextStyle(color: Color(0xff916774)),
//             ),
//             trailing: ConstrainedBox(
//               constraints: BoxConstraints(maxWidth: 120),  // Constrain the width of the Row
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,  // Make sure the Row takes up minimum space
//                 children: [
//                   Icon(Icons.linked_camera_outlined),
//                   SizedBox(width: 8),  // Add spacing between icon and text
//                   Text(
//                     "8:00 PM",
//                     style: TextStyle(color: Color(0xff916774)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               decoration: BoxDecoration(
//                 color: Color(0xfff2e6ea),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               height: 45,
//               width: 45,
//               child: Icon(Icons.check),
//             ),
//             title: Text("Cleanser"),
//             subtitle: Text(
//               "Cetaphil Gentle Skin Cleanser",
//               style: TextStyle(color: Color(0xff916774)),
//             ),
//             trailing: ConstrainedBox(
//               constraints: BoxConstraints(maxWidth: 120),  // Constrain the width of the Row
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,  // Make sure the Row takes up minimum space
//                 children: [
//                   Icon(Icons.linked_camera_outlined),
//                   SizedBox(width: 8),  // Add spacing between icon and text
//                   Text(
//                     "8:00 PM",
//                     style: TextStyle(color: Color(0xff916774)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               decoration: BoxDecoration(
//                 color: Color(0xfff2e6ea),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               height: 45,
//               width: 45,
//               child: Icon(Icons.check),
//             ),
//             title: Text("Cleanser"),
//             subtitle: Text(
//               "Cetaphil Gentle Skin Cleanser",
//               style: TextStyle(color: Color(0xff916774)),
//             ),
//             trailing: ConstrainedBox(
//               constraints: BoxConstraints(maxWidth: 120),  // Constrain the width of the Row
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,  // Make sure the Row takes up minimum space
//                 children: [
//                   Icon(Icons.linked_camera_outlined),
//                   SizedBox(width: 8),  // Add spacing between icon and text
//                   Text(
//                     "8:00 PM",
//                     style: TextStyle(color: Color(0xff916774)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               decoration: BoxDecoration(
//                 color: Color(0xfff2e6ea),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               height: 45,
//               width: 45,
//               child: Icon(Icons.check),
//             ),
//             title: Text("Cleanser"),
//             subtitle: Text(
//               "Cetaphil Gentle Skin Cleanser",
//               style: TextStyle(color: Color(0xff916774)),
//             ),
//             trailing: ConstrainedBox(
//               constraints: BoxConstraints(maxWidth: 120),  // Constrain the width of the Row
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,  // Make sure the Row takes up minimum space
//                 children: [
//                   Icon(Icons.linked_camera_outlined),
//                   SizedBox(width: 8),  // Add spacing between icon and text
//                   Text(
//                     "8:00 PM",
//                     style: TextStyle(color: Color(0xff916774)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               decoration: BoxDecoration(
//                 color: Color(0xfff2e6ea),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               height: 45,
//               width: 45,
//               child: Icon(Icons.check),
//             ),
//             title: Text("Cleanser"),
//             subtitle: Text(
//               "Cetaphil Gentle Skin Cleanser",
//               style: TextStyle(color: Color(0xff916774)),
//             ),
//             trailing: ConstrainedBox(
//               constraints: BoxConstraints(maxWidth: 120),  // Constrain the width of the Row
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,  // Make sure the Row takes up minimum space
//                 children: [
//                   Icon(Icons.linked_camera_outlined),
//                   SizedBox(width: 8),  // Add spacing between icon and text
//                   Text(
//                     "8:00 PM",
//                     style: TextStyle(color: Color(0xff916774)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               decoration: BoxDecoration(
//                 color: Color(0xfff2e6ea),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               height: 45,
//               width: 45,
//               child: Icon(Icons.check),
//             ),
//             title: Text("Cleanser"),
//             subtitle: Text(
//               "Cetaphil Gentle Skin Cleanser",
//               style: TextStyle(color: Color(0xff916774)),
//             ),
//             trailing: ConstrainedBox(
//               constraints: BoxConstraints(maxWidth: 120),  // Constrain the width of the Row
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,  // Make sure the Row takes up minimum space
//                 children: [
//                   Icon(Icons.linked_camera_outlined),
//                   SizedBox(width: 8),  // Add spacing between icon and text
//                   Text(
//                     "8:00 PM",
//                     style: TextStyle(color: Color(0xff916774)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DailySkinCareScreen extends StatelessWidget {
  const DailySkinCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F3F5),
      appBar: AppBar(
        backgroundColor: Color(0xFFF9F3F5),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Daily Skincare",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  routineItem(
                    title: "Cleanser",
                    subtitle: "Cetaphil Gentle Skin Cleanser",
                    time: "8:00 PM",
                  ),
                  routineItem(
                    title: "Toner",
                    subtitle: "Thayers Witch Hazel Toner",
                    time: "8:02 PM",
                  ),
                  routineItem(
                    title: "Moisturizer",
                    subtitle: "Kiehl's Ultra Facial Cream",
                    time: "8:04 PM",
                  ),
                  routineItem(
                    title: "Sunscreen",
                    subtitle: "Supergoop Unseen Sunscreen SPF 40",
                    time: "8:06 PM",
                  ),
                  routineItem(
                    title: "Lip Balm",
                    subtitle: "Glossier Birthday Balm Dotcom",
                    time: "8:08 PM",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF916774),
        unselectedItemColor: Color(0xFF916774),
        backgroundColor: Color(0xFFF9F3F5),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Routine",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Streaks",
          ),
        ],
      ),
    );
  }

  Widget routineItem({required String title, required String subtitle, required String time}) {
    return ListTile(
      leading: Container(
        decoration: BoxDecoration(
          color: Color(0xfff2e6ea),
          borderRadius: BorderRadius.circular(10),
        ),
        height: 45,
        width: 45,
        child: Icon(
          Icons.check,
          color: Color(0xFF916774),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF333333),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Color(0xff916774)),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.linked_camera_outlined, color: Color(0xFF916774)),
          SizedBox(width: 8),
          Text(
            time,
            style: TextStyle(color: Color(0xff916774)),
          ),
        ],
      ),
    );
  }
}