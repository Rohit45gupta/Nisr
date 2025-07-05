import 'package:flutter/material.dart';

class AdminCustomDrawer extends StatefulWidget {
  const AdminCustomDrawer({super.key});

  @override
  AdminCustomDrawerState createState() => AdminCustomDrawerState();
}

class AdminCustomDrawerState extends State<AdminCustomDrawer> {
  String? _expandedItem;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            child: Row(
              children: [
                Icon(Icons.dashboard, color: Colors.white, size: 30),
                SizedBox(width: 10),
                Text("ADMIN\nDASHBOARD",
                    style: TextStyle(color: Colors.white, fontSize: 20)),
              ],
            ),
          ),
          _buildMenuItemWithSubMenu("DASHBOARD", Icons.group, []),
          _buildMenuItemWithSubMenu("ONLINE ADMISSION", Icons.group, [
            "• Online Admission",
            "• Admission Fees",
            "• Setting",
          ]),
          _buildMenuItemWithSubMenu("STUDENT INFO", Icons.info, [
            "• Students",
            "• Student Category",
            "• Promote Students",
            "• Disabled Students",
            "• Guardian",
          ]),
          _buildMenuItemWithSubMenu("ROUTINES", Icons.calendar_today, [
            "• Class Routine",
            "• Exam Routine",
          ]),
          _buildMenuItemWithSubMenu("ATTENDANCE", Icons.assignment, [
            "• Attendance",
            "• Attendance Report",
            "• Notification Setup",
          ]),
          _buildMenuItemWithSubMenu("FEE", Icons.attach_money, [
            "• Group",
            "• Type",
            "• Master",
            "• Assign",
            "• Collect"
          ]),
          _buildMenuItemWithSubMenu("HOMEWORK", Icons.book, [
            "• Homeworks",
          ]),
          _buildMenuItemWithSubMenu("COMMUNICATION", Icons.chat, [
            "• Notice Board",
            "• SMS/Mail",
            "• SMS/Mail Template",
          ]),
          _buildMenuItemWithSubMenu("LIVE CLASS", Icons.video_call, [
            "• Gmeet",
          ]),
          _buildMenuItemWithSubMenu("ACCOUNTS", Icons.account_balance, [
            "• Income & Expense Head",
            "• Income",
            "• Expense",
          ]),
          _buildMenuItemWithSubMenu("REPORT", Icons.pie_chart, [
            "• Marksheet",
            "• Marit List",
            "• Progress Card",
            "• Due Fees",
            "• Fees Collection",
            "• Accounts",
            "• Class Routine",
            "• Exam Routine",
            "• Attendance",
          ]),
          _buildMenuItemWithSubMenu("STAFF MANAGE", Icons.people, [
            "• Roles",
            "• Staff",
            "• Department",
            "• Designation",
          ]),
          _buildMenuItemWithSubMenu("SETTINGS", Icons.settings, [
            "• General Settings",
            "• Storage Settings",
            "• Task Schedules",
            "• Software Update",
            "• Recaptcha Setting",
            "• Payment Gateway Setting",
            "• Email Setting",
            "• Notification Setting",
            "• Genders",
            "• Religions",
            "• Blood Groups",
            "• Sessions"
          ]),
        ],
      ),
    );
  }


  Widget _buildMenuItemWithSubMenu(String title, IconData icon, List<String>? options) {
    return ExpansionTile(
      leading: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
        ),
        height: 40,
        width: 40,
        child: Icon(icon, color: Colors.grey),
      ),
      title: Text(title),
      initiallyExpanded: _expandedItem == title,
      children: options!.map((option) => _buildSubMenuItem(option)).toList(),
    );
  }


  Widget _buildSubMenuItem(String subMenuTitle) {
    return ListTile(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            subMenuTitle,
            style: TextStyle(fontSize: 16,
              fontWeight: subMenuTitle.startsWith('•') ? FontWeight.bold : FontWeight.bold,
            ),
          ),
        ],
      ),
      onTap: () {
      },
    );
  }
}
