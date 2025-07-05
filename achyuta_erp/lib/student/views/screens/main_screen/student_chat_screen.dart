import 'package:achyuta_erp/student/views/screens/widgets/student_appbar_widget.dart';
import 'package:achyuta_erp/student/views/screens/widgets/student_custom_drawer.dart';
import 'package:flutter/material.dart';

class StudentChatScreen extends StatelessWidget {

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, String>> chatList = [
    {'name': 'Teacher 1', 'message': 'heko', 'time': '4 days ago', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 2', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 3', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 5', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 6', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 7', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 9', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 10', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 11', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 12', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
    {'name': 'Teacher 13', 'message': 'No Message', 'time': '0 min', 'image': "assets/images/chat_logo.png"},
  ];

  StudentChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: StudentCustomDrawer(),
      appBar: StudentAppbarWidget(appBarText: "Chat",
        onPressed: () {
          scaffoldKey.currentState?.openDrawer();
        },),
      body: Stack(
        fit: StackFit.expand,
        children: [
        // Background Image
        Image.asset(
        'assets/images/app_background_image.jpg',
        fit: BoxFit.cover,
      ),
          ListView.builder(
            itemCount: chatList.length,
            itemBuilder: (context, index) {
              var chat = chatList[index];
              return Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: chat['image']!.isNotEmpty
                          ? AssetImage(chat['image']!) as ImageProvider
                          : const AssetImage('assets/no_image.png'),
                    ),
                    title: Text(chat['name']!),
                    subtitle: Text(chat['message']!,style: TextStyle(fontSize: 13,color: Colors.grey)),
                    trailing: Text(chat['time']!,style: TextStyle(fontSize: 13,color: Colors.grey),),
                  ),
                  Divider()
                ],
              );
            },
          ),
      ]
      )
    );
  }
}
