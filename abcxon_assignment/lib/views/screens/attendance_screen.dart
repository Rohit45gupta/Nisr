import 'package:dropdown_model_list/drop_down/model.dart';
import 'package:dropdown_model_list/drop_down/select_drop_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AttendanceScreen extends StatefulWidget {
  @override
  _AttendanceScreenState createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  String selectedClass = 'Class 1';
  String selectedSection = 'A';

  DropListModel dropListModel = DropListModel([
    OptionItem(id: "1", title: "Jatin Sharma", data: 'CSE Student'),
    OptionItem(id: "2", title: "Puneet Chand", data: 'CSE Student'),
    OptionItem(id: "3", title: "Vikas Bhardwaj", data: 'CSE Student'),
    OptionItem(id: "4", title: "Vikas Bhardwaj", data: 'CSE Student'),
    OptionItem(id: "5", title: "Vikas Bhardwaj", data: 'CSE Student'),
  ]);

  OptionItem optionItemSelected = OptionItem(title: "Select User");

  List<Map<String, dynamic>> students = [
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0757/104"},
    {"id": "123457", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "A", "roll_id": "#FM-X-23-0758/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "L", "roll_id": "#FM-X-23-0759/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "H", "roll_id": "#FM-X-23-0760/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "L", "roll_id": "#FM-X-23-0761/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0762/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0763/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0764/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0765/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0765/104"},
    {"id": "123456", "name": "POOJA KUMARI", "date": "12-10-24", "attendance_type": "P", "roll_id": "#FM-X-23-0765/104"}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(70)), // Circular edges
          child: AppBar(
            backgroundColor: Color(0xff72a165),
            title: const Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(CupertinoIcons.money_dollar_circle, color: Colors.white),
                SizedBox(width: 10),
                Text('STUDENT ATTENDANCE', style: TextStyle(color: Colors.white)),
              ],
            ),
            centerTitle: true,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(1.0),
        child: Column(
          children: [
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: SelectDropList(
                    itemSelected: optionItemSelected,
                    dropListModel: dropListModel,
                    showIcon: false,
                    showArrowIcon: true,
                    showBorder: true,
                    paddingTop: 0,
                    onOptionSelected: (optionItem) {
                      setState(() {
                        optionItemSelected = optionItem;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: SelectDropList(
                    itemSelected: optionItemSelected,
                    dropListModel: dropListModel,
                    showIcon: false,
                    showArrowIcon: true,
                    showBorder: true,
                    paddingTop: 0,
                    onOptionSelected: (optionItem) {
                      setState(() {
                        optionItemSelected = optionItem;
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            searchButton(text: "SEARCH", onPressed: () {}, color: Color(0xff2d5377)),
            SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: students.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0),
                  color: Colors.white,
                  elevation: 5,
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1),
                    borderSide: BorderSide(color: Colors.grey.shade300, width: 01),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(students[index]['name'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                            Text(students[index]["roll_id"], style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Divider(height: 15, color: Colors.black),
                        Row(
                          children: [
                            attendanceButton(index, 'P', Colors.green),
                            attendanceButton(index, 'A', Colors.red),
                            attendanceButton(index, 'L', Colors.orange),
                            attendanceButton(index, 'H', Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 15),
            searchButton(text: "SAVE", onPressed: () {}, color: Color(0xff72a165)),
          ],
        ),
      ),
    );
  }

  Widget searchButton({required String text, required void Function()? onPressed, Color? color}) {
    return MaterialButton(
      minWidth: 150,
      color: color,
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: TextStyle(color: Colors.white)),
    );
  }

  Widget attendanceButton(int studentIndex, String label, Color color) {
    String currentAttendanceType = students[studentIndex]['attendance_type'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: SizedBox(
        width: 50,
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              students[studentIndex]['attendance_type'] = label;
            });
          },
          child: Text(
            label,
            textAlign: TextAlign.start,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: currentAttendanceType == label ? color : Colors.grey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
      ),
    );
  }
}
