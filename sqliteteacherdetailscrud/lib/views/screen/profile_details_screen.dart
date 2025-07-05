import 'package:flutter/material.dart';
import 'package:sqliteteacherdetailscrud/views/screen/profile_details.dart';


class ProfileDetailsScreen extends StatefulWidget {
  const ProfileDetailsScreen({super.key});

  @override
  ProfileDetailsScreenState createState() => ProfileDetailsScreenState();
}

class ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  String? selectedLanguage; // Variable to hold the selected language

  // List of languages to choose from
  final List<String> languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Chinese',
    'Hindi',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var height = screenSize.height;
    var width = screenSize.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(
          // gradient: LinearGradient(
          //   colors: [Colors.blue, Colors.purple], // Gradient colors
          //   begin: Alignment.topLeft,
          //   end: Alignment.bottomRight,
          // ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ListView( // ListView for scrolling
            children: [
              const SizedBox(height: 20,),
              Text(
                'PROFILE DETAILS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: height * 0.03, // Responsive font size
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Change to white for contrast
                ),
              ),
              SizedBox(height: height * 0.05),

              // Comfortable Languages Dropdown
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 28.0),
                    child: Text(
                      'Select Language',
                      style: TextStyle(color: Colors.black), // Change to white for contrast
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: DropdownButtonFormField<String>(
                          value: selectedLanguage,
                          hint: const Text(
                            '',
                            style: TextStyle(color: Colors.black), // Change to white for contrast
                          ),
                          decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                            ),
                          ),
                          items: languages.map((String language) {
                            return DropdownMenuItem<String>(
                              value: language,
                              child: Text(language, style: const TextStyle(color: Colors.black)), // Text color
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedLanguage = newValue;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),

              // Add Bio TextField
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 28.0),
                    child: Text(
                      'Add Bio',
                      style: TextStyle(color: Colors.black), // Change to white for contrast
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  const TextField(
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Colors.black), // Change to white for contrast
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 28.0),
                    child: Text(
                      'Add Skills',
                      style: TextStyle(color: Colors.black), // Change to white for contrast
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  const TextField(
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Colors.black), // Change to white for contrast
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 28.0),
                    child: Text(
                      'Add Likes & Dislikes',
                      style: TextStyle(color: Colors.black), // Change to white for contrast
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  const TextField(
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Colors.black), // Change to white for contrast
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black), // Change to white for contrast
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.05),

              // Reset and Save buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(
                    onPressed: () {
                      // Reset action
                    },
                    color: Colors.white,
                    textColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.1, vertical: height * 0.015),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.blue),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text('RESET'),
                  ),
                  MaterialButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>  const ProfileDetails(),));
                    },
                    color: Colors.blue,
                    textColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.1, vertical: height * 0.015),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text('SAVE'),
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),

              // const Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     Icon(Icons.circle, size: 10, color: Colors.lightBlueAccent),
              //     SizedBox(width: 5),
              //     Icon(Icons.circle, size: 10, color: Colors.lightBlueAccent),
              //     SizedBox(width: 5),
              //     Icon(Icons.circle, size: 10, color: Colors.lightBlueAccent),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}