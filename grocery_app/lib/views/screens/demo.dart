// // import 'package:flutter/material.dart';
// // import 'package:grocery_app/views/screens/widget/text_form_field_widget.dart';
// //
// // void main() {
// //   runApp(MaterialApp(home: SignInScreen()));
// // }
// //
// // class SignInScreen extends StatelessWidget {
// //   final emailController = TextEditingController();
// //   final passwordController = TextEditingController();
// //   final GlobalKey<FormState> key = GlobalKey<FormState>();
// //
// //   SignInScreen({Key? key}) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: Form(
// //         key: key, // This key is required for the form validation
// //         child: SafeArea(
// //           child: Center(
// //             child: Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 24.0),
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   // Logo
// //                   Column(
// //                     children: [
// //                       CircleAvatar(
// //                         radius: 40,
// //                         backgroundColor: Colors.blue[50],
// //                         child: Icon(Icons.medical_services, size: 40, color: Colors.blue),
// //                       ),
// //                       const SizedBox(height: 8),
// //                       const Text(
// //                         "Adhicine",
// //                         style: TextStyle(
// //                           fontSize: 20,
// //                           fontWeight: FontWeight.bold,
// //                           color: Colors.black54,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 48),
// //
// //                   // Sign In Title
// //                   const Align(
// //                     alignment: Alignment.centerLeft,
// //                     child: Text(
// //                       "Sign In",
// //                       style: TextStyle(
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 16),
// //
// //                   // Email Field
// //                   TextFormFieldWidget(
// //                     hintText: "Email",
// //                     obscureText: false,
// //                     controller: emailController,
// //                     validator: (value) {
// //                       if (value!.isEmpty) {
// //                         return "Incorrect email address";
// //                       }
// //                       return null; // Valid email
// //                     },
// //                     prefixIcon: const Icon(Icons.alternate_email),
// //                   ),
// //                   const SizedBox(height: 16),
// //
// //                   // Password Field
// //                   TextFormFieldWidget(
// //                     hintText: "Password",
// //                     obscureText: true,
// //                     controller: passwordController,
// //                     validator: (value) {
// //                       if (value!.isEmpty) {
// //                         return "Password don't match";
// //                       }
// //                       return null; // Valid password
// //                     },
// //                     prefixIcon: const Icon(Icons.lock_outline),
// //                     suffixIcon: const Icon(Icons.visibility_off_outlined),
// //                   ),
// //                   const SizedBox(height: 8),
// //
// //                   // Forgot Password
// //                   Align(
// //                     alignment: Alignment.centerRight,
// //                     child: TextButton(
// //                       onPressed: () {},
// //                       child: const Text(
// //                         "Forgot Password?",
// //                         style: TextStyle(color: Colors.blue),
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 16),
// //
// //                   // Sign In Button
// //                   ElevatedButton(
// //                     onPressed: () {
// //                       // Validate form fields
// //                       if (key.currentState?.validate() ?? false) {
// //                         // All fields are valid, proceed with sign-in logic
// //                         print('Form is valid');
// //                       } else {
// //                         // If the form is invalid, show a message or handle the error
// //                         print('Form is invalid');
// //                       }
// //                     },
// //                     style: ElevatedButton.styleFrom(
// //                       minimumSize: const Size(double.infinity, 50),
// //                       backgroundColor: const Color(0xff6f8bef),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(25),
// //                       ),
// //                     ),
// //                     child: const Text("Sign In", style: TextStyle(fontSize: 16, color: Colors.white)),
// //                   ),
// //                   const SizedBox(height: 16),
// //
// //                   // OR Divider
// //                   Row(
// //                     children: const [
// //                       Expanded(child: Divider()),
// //                       Padding(
// //                         padding: EdgeInsets.symmetric(horizontal: 8),
// //                         child: Text("OR"),
// //                       ),
// //                       Expanded(child: Divider()),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 16),
// //
// //                   // Continue with Google
// //                   ElevatedButton.icon(
// //                     onPressed: () {},
// //                     icon: Image.asset('assets/images/google_logo.png', height: 20), // Replace with your image asset
// //                     label: const Text("Continue with Google", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
// //                     style: ElevatedButton.styleFrom(
// //                       minimumSize: const Size(double.infinity, 50),
// //                       backgroundColor: Colors.white,
// //                       foregroundColor: Colors.black54,
// //                       side: const BorderSide(color: Colors.grey),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(25),
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 24),
// //
// //                   // Footer
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       const Text("New to Adhicine?"),
// //                       TextButton(
// //                         onPressed: () {},
// //                         child: const Text(
// //                           "Sign Up",
// //                           style: TextStyle(color: Colors.blue),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MaterialApp(home: AddMedicinesScreen()));
// }
//
// class AddMedicinesScreen extends StatelessWidget {
//   const AddMedicinesScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Add Medicines", style: TextStyle(color: Colors.black)),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Search Field
//               TextField(
//                 decoration: InputDecoration(
//                   hintText: "Search Medicine Name",
//                   prefixIcon: const Icon(Icons.search),
//                   suffixIcon: Icon(Icons.mic,size: 18,),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//
//               // Compartment Section
//               const Text("Compartment", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: List.generate(
//                   6,
//                       (index) => Container(
//                     width: 48,
//                     height: 48,
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: index == 0 ? Colors.blue : Colors.grey.shade300),
//                       borderRadius: BorderRadius.circular(8),
//                       color: Colors.blue.shade50,
//                     ),
//                     child: Text(
//                       "${index + 1}",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: index == 0 ? Colors.blue : Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//
//               // Colour Section
//               const Text("Colour", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Color(0xfff9cfef), Color(0xffc1b6ff), Color(0xfffe9796), Color(0xffcefabf), Color(0xfff8c390), Color(0xffbbe6fe)
//                 ].map((color) {
//                   return CircleAvatar(backgroundColor: color, radius: 24);
//                 }).toList(),
//               ),
//               const SizedBox(height: 16),
//
//               // Type Section
//               const Text("Type", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                  Column(
//                     children: [
//                       Image.asset("assets/images/capsule_image.png",height: 50,width: 50),
//                       SizedBox(height: 8,),
//                       Text("Tablet"),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       Image.asset("assets/images/capsule_image.png",height: 50,width: 50),
//                       SizedBox(height: 8,),
//                       Text("Tablet"),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       Image.asset("assets/images/capsule_image.png",height: 50,width: 50),
//                       SizedBox(height: 8,),
//                       Text("Tablet"),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       Image.asset("assets/images/capsule_image.png",height: 50,width: 50),
//                       SizedBox(height: 8,),
//                       Text("Tablet"),
//                     ],
//                   ),
//                 ]
//               ),
//               const SizedBox(height: 16),
//
//               // Quantity Section
//               const Text("Quantity", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       decoration: InputDecoration(
//                         hintText: "Take 1/2 Pill",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   SizedBox(
//                     width: 45,
//                     child: Center(
//                       child: MaterialButton(
//                         shape: OutlineInputBorder(borderRadius: BorderRadius.circular(5),borderSide: BorderSide(color: Color(0xff6f8bef))),
//                         height: 45,
//                         child: const Icon(Icons.remove,color: Color(0xff6f8bef),),
//                         onPressed: () {},
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 4,),
//                   SizedBox(
//                     width: 45,
//                     child: MaterialButton(
//                       shape: OutlineInputBorder(borderRadius: BorderRadius.circular(4),borderSide: BorderSide(color: Color(0xff6f8bef))),
//                       height: 45,
//                       child: const Icon(Icons.add,color: Colors.white,),
//                       color: Color(0xff6f8bef),
//                       onPressed: () {},
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//
//               // Total Count Section
//               const Text("Total Count", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   const Text("01", style: TextStyle(fontWeight: FontWeight.bold)),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: Slider(
//                       value: 1,
//                       onChanged: (value) {},
//                       min: 1,
//                       max: 100,
//                     ),
//                   ),
//                   const Text("100", style: TextStyle(fontWeight: FontWeight.bold)),
//                 ],
//               ),
//               const SizedBox(height: 16),
//
//               // Date Section
//               const Text("Set Date", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Expanded(
//                     child: Container(
//                       height: 35,
//                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),border: Border.all(width: 1,color: Colors.grey)),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: const Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                            Text("Today"),
//                            Icon(Icons.arrow_forward_ios,size: 15,)
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 8,),
//                   Expanded(
//                     child: Container(
//                       height: 35,
//                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),border: Border.all(width: 1,color: Colors.grey)),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                            Text("End Day"),
//                            Icon(Icons.arrow_forward_ios,size: 15,)
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//
//               // Frequency Section
//               const Text("Frequency of Days", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
//                 value: "Everyday",
//                 items: ["Everyday", "Alternate Days", "Weekly"]
//                     .map((value) => DropdownMenuItem(child: Text(value), value: value))
//                     .toList(),
//                 onChanged: (value) {},
//               ),
//               const SizedBox(height: 16),
//
//               // How Many Times Section
//               const Text("How many times a Day", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
//                 value: "Three Time",
//                 items: ["Once", "Twice", "Three Time"]
//                     .map((value) => DropdownMenuItem(child: Text(value), value: value))
//                     .toList(),
//                 onChanged: (value) {},
//               ),
//               const SizedBox(height: 16),
//
//               Column(
//                 children: [
//                   ListTile(
//                     leading: Icon(Icons.access_time,color: Colors.grey,),
//                     title: Text("Dose 1",style: TextStyle(fontWeight: FontWeight.bold)),
//                     trailing: Icon(Icons.arrow_forward_ios,size: 12,),
//                   ),
//                   Divider(),
//                   ListTile(
//                     leading: Icon(Icons.access_time,color: Colors.grey,),
//                     title: Text("Dose 2",style: TextStyle(fontWeight: FontWeight.bold),),
//                     trailing: Icon(Icons.arrow_forward_ios,size: 12,),
//                   ),
//                   Divider(),
//                   ListTile(
//                     leading: Icon(Icons.access_time,color: Colors.grey,),
//                     title: Text("Dose 2",style: TextStyle(fontWeight: FontWeight.bold)),
//                     trailing: Icon(Icons.arrow_forward_ios,size: 12,),
//                   ),
//                   Divider(),
//                 ],
//               ),
//
//               const SizedBox(height: 16),
//
//               // Food Timing Section
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xffb3c3fe),
//                   ),onPressed: (){}, child: Text("Before Food",style: TextStyle(color: Colors.black),)
//                   ) ,
//                   ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xfff1f1ff),
//                   ),onPressed: (){}, child: Text("Before Food",style: TextStyle(color: Colors.black))
//                   ) ,
//                   ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xfff1f1ff),
//                   ),onPressed: (){}, child: Text("Before Food",style: TextStyle(color: Colors.black))
//                   ) ,
//                 ],
//               ),
//               const SizedBox(height: 24),
//
//               // Add Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent.shade400,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                   ),
//                   child: const Text("Add", style: TextStyle(fontSize: 16,color: Colors.white)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
