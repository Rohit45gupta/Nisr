import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class StudentCustomDrawer extends StatelessWidget {
  const StudentCustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header Section with dynamic content
          Container(
            height: MediaQuery.of(context).size.height * 0.25, // Dynamically adjust height based on screen size
            decoration: BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                // Profile Icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Icon(Icons.image, size: 40, color: Colors.grey[700]),
                ),
                SizedBox(width: 10),
                // User Info
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 34),
                  child: SafeArea(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Student111",
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        SizedBox(height: 1),
                        Text(
                          "student111@gmail.com",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(height: 1),
                        Text(
                          "0147852111",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Make the list scrollable
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(height: 40,),
                _buildDrawerItem(Iconsax.home_2, "Home", Color(0xff0ecbf5)),
                SizedBox(height: 20,),
                _buildDrawerItem(Icons.account_circle_outlined, "My Profile", Color(0xff6067f3)),
                SizedBox(height: 20,),
                _buildDrawerItem(Icons.account_circle_outlined, "Profile Update", Color(0xff485cff)),
                SizedBox(height: 20,),
                _buildDrawerItem(Icons.settings_outlined, "Language", Color(0xff0689f9)),
                SizedBox(height: 20,),
                _buildDrawerItem(Icons.logout, "Logout", Color(0xff585858)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, Color color) {
    return ListTile(
      leading: Container(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
        height: 40,
        width: 40,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      onTap: () {},
    );
  }
}
