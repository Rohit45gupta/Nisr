import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentSubjectScreen extends StatelessWidget {
  const ParentSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_sharp, color: Colors.white),
            ),
          ),
        ),
        title: Text("Subjects", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/app_background_image.jpg',
            fit: BoxFit.cover,
          ),
          Column(
            children: [
              Container(
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("My Subjects List",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text("7",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      subjectCardWidget(
                          subjectName: "Bangla",
                          teacherName: "Teacher 3",
                          subjectCode: "101",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Theory",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "English",
                          teacherName: "Teacher 2",
                          subjectCode: "102",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Theory",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "Math",
                          teacherName: "Teacher 7",
                          subjectCode: "103",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Theory",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "Physics",
                          teacherName: "Teacher 9",
                          subjectCode: "104",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Practical",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "Chemistry",
                          teacherName: "Teacher 12",
                          subjectCode: "105",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Practical",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "Biology",
                          teacherName: "Teacher 6",
                          subjectCode: "106",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Theory",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "History",
                          teacherName: "Teacher 2",
                          subjectCode: "109",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Theory",
                          typeTextColor: Colors.purple),
                      subjectCardWidget(
                          subjectName: "Economic",
                          teacherName: "Teacher 2",
                          subjectCode: "109",
                          typeBackgroundColor: Colors.purple.shade100,
                          typeText: "Theory",
                          typeTextColor: Colors.purple),
                    ],
                  ),
                )
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget subjectCardWidget(
      {required String subjectName,
        required String teacherName,
        required String subjectCode,
        required Color typeBackgroundColor,
        required String typeText,
        required Color typeTextColor}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.menu_book, color: Colors.purple, size: 28),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subjectName,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(teacherName,
                    style: TextStyle(color: Colors.grey.shade700)),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                subjectCode,
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.purple.shade300),
              ),
              SizedBox(height: 4),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: typeBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  typeText,
                  style: TextStyle(
                    color: typeTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
