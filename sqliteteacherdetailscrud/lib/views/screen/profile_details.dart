import 'package:flutter/material.dart';
import 'package:sqliteteacherdetailscrud/views/screen/profile_details_screen.dart';

class ProfileDetails extends StatefulWidget {
  const ProfileDetails({super.key});

  @override
  ProfileDetailsScreenState createState() => ProfileDetailsScreenState();
}

class ProfileDetailsScreenState extends State<ProfileDetails> {
  final TextEditingController candidateController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  bool isEducationPursuing = false;
  bool isJobPursuing = false;

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white, // Dark blue background
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Profile Details',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        // padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Container(
            // width: screenWidth * 0.9,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            decoration: const BoxDecoration(
              color: Colors.white, // White container for contrast
              // borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  // blurRadius: 10,
                  // offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTextField("Candidate Name", candidateController),
                buildTextField("Address", addressController),
                buildTextField("Contact Number", contactController),
                buildTextField("Email Address", emailController),

                // Education Radio Buttons
                buildRadioSection(
                  "Education",
                  isEducationPursuing,
                      (value) {
                    setState(() {
                      isEducationPursuing = value!;
                    });
                  },
                ),

                // Job Status Radio Button
                buildRadioSection(
                  "Any Job",
                  isJobPursuing,
                      (value) {
                    setState(() {
                      isJobPursuing = value!;
                    });
                  },
                ),

                // Buttons Row (Reset and Next)
                const SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        candidateController.clear();
                        addressController.clear();
                        contactController.clear();
                        emailController.clear();
                        setState(() {
                          isEducationPursuing = false;
                          isJobPursuing = false;
                        });
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black), // Black button
                      child: const Text('RESET', style: TextStyle(color: Colors.white)),
                    ),
                    ElevatedButton(
                      onPressed: () {



                        // Handle Next Button
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileDetailsScreen(),));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue), // Blue button
                      child: const Text('NEXT', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       Padding(
          padding: const EdgeInsets.only(left: 28.0),
          child: Text(
            label,
            style: const TextStyle(color: Colors.black),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelStyle: TextStyle(color: Colors.black),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blue), // Blue border on focus
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget buildRadioSection(String title, bool groupValue, ValueChanged<bool?> onChanged) {
    return Row(
      children: [
        Radio(
          value: true,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: Colors.blue, // Blue for selected radio button
        ),
        Column(
          children: [
            Text("$title Pursuing", style: const TextStyle(color: Colors.black)),
          ],
        ),
        Radio(
          value: false,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: Colors.blue, // Blue for selected radio button
        ),
        const Text('Completed', style: TextStyle(color: Colors.black)),
      ],
    );
  }
}
