// HomeScreen //

  // import 'package:flutter/material.dart';
  //
  // class BoardingPointScreen extends StatelessWidget {
  //   @override
  //   Widget build(BuildContext context) {
  //     return Scaffold(
  //       backgroundColor: Colors.white,
  //       appBar: AppBar(
  //         backgroundColor: Colors.white,
  //         elevation: 0,
  //         leading: IconButton(
  //           icon: Icon(Icons.arrow_back, color: Colors.black),
  //           onPressed: () {
  //             // Handle back button press
  //           },
  //         ),
  //         title: Text('Boarding point', style: TextStyle(color: Colors.black)),
  //         actions: [
  //           TextButton(
  //             child: Text('Modify', style: TextStyle(color: Colors.blue)),
  //             onPressed: () {
  //               // Handle modify button press
  //             },
  //           ),
  //         ],
  //       ),
  //       body: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Padding(
  //             padding: EdgeInsets.all(16),
  //             child: Text(
  //               'Showing available boats',
  //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           Expanded(
  //             child: ListView.builder(
  //               itemCount: 40, // Number of boat listings
  //               itemBuilder: (context, index) {
  //                 return BoatListingCard();
  //               },
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }
  // }
  //
  // class BoatListingCard extends StatelessWidget {
  //   @override
  //   Widget build(BuildContext context) {
  //     return
  //       // Card(
  //       // margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  //       // child:
  //       Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Stack(
  //             children: [
  //               Card(
  //                 color: Colors.blueGrey.withOpacity(0.1),
  //       // Colors.blueAccent.withOpacity(0.3)
  //                 child: Image.asset(
  //                   'assets/images/img1.png', // Replace with actual image paths
  //                   fit: BoxFit.cover,
  //                   height: 250,
  //                   width: double.infinity,
  //                 ),
  //               ),
  //               Positioned(
  //                 top: 8,
  //                 right: 8,
  //                 child: Container(
  //                   padding: EdgeInsets.symmetric(horizontal: 9, vertical: 6),
  //                   decoration: BoxDecoration(
  //                     color: Colors.white,
  //                     borderRadius: BorderRadius.circular(12),
  //                   ),
  //                   child: Row(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       Icon(Icons.person, size: 16),
  //                       SizedBox(width: 4),
  //                       Text('40 seats', style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold)),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //           Padding(
  //             padding: EdgeInsets.all(16),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   'Assam Travel Service',
  //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //                 ),
  //                 SizedBox(height: 4),
  //                 Text(
  //                   'Neamati Ghat to Majuli Island | 1 hr 6 min journey ends at Kamalabari Ghat',
  //                   style: TextStyle(fontSize: 14, color: Colors.grey[600]),
  //                 ),
  //                 SizedBox(height: 8),
  //                 Text(
  //                   '₹ 1500 / Adult',
  //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ],
  //       // ),
  //     );
  //   }
  // }

// Details Screen//


// import 'package:flutter/material.dart';
//
//
// void main(){
//   runApp(myApp());
// }
// class myApp extends StatelessWidget {
//   const myApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: BoatDetailsScreen(),
//     );
//   }
// }
//
//
// class BoatDetailsScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background Image
//           Image.asset(
//             'assets/images/img1.png', // Replace with your actual image
//             fit: BoxFit.cover,
//             height: double.infinity,
//             width: double.infinity,
//           ),
//
//           // Content
//           SafeArea(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top buttons
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CircleAvatar(
//                         backgroundColor: Colors.white,
//                         child: IconButton(
//                           icon: Icon(Icons.arrow_back, color: Colors.black),
//                           onPressed: () => Navigator.pop(context),
//                         ),
//                       ),
//                       CircleAvatar(
//                         backgroundColor: Colors.white,
//                         child: IconButton(
//                           icon: Icon(Icons.share, color: Colors.black),
//                           onPressed: () {/* Implement share functionality */},
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacer(),
//                 // Bottom card
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(20),
//                       topRight: Radius.circular(20),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Assam Travel Service',
//                           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: 8),
//                         Text(
//                           'This hotel features air-conditioned cabins, great seating, and onboard dining plus entertainment options.',
//                           style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                         ),
//                         SizedBox(height: 16),
//                         Row(
//                           children: [
//                             Icon(Icons.event_seat, size: 16, color: Colors.grey),
//                             SizedBox(width: 4),
//                             Text('Wed, Jun 20 · 2 Passengers', style: TextStyle(color: Colors.grey)),
//                           ],
//                         ),
//                         SizedBox(height: 16),
//                         Text('Amenities', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                         SizedBox(height: 8),
//                         _buildAmenityItem(Icons.wc, 'Clean Restrooms'),
//                         _buildAmenityItem(Icons.chair, 'Comfortable Seating arrangements'),
//                         _buildAmenityItem(Icons.restaurant, 'Onboard Dining'),
//                         SizedBox(height: 16),
//                         Text('Safety Features', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                         SizedBox(height: 8),
//                         _buildSafetyItem('Life jackets provided to all passengers'),
//                         _buildSafetyItem('Emergency medical kit available'),
//                         SizedBox(height: 16),
//                         Text('Special notes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                         SizedBox(height: 8),
//                         _buildSpecialNote('Please arrive 30 minutes before departure'),
//                         _buildSpecialNote('Carry a valid ID for verification'),
//                         SizedBox(height: 24),
//                         ElevatedButton(
//                           child: Text('Go to passenger details'),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.amber,
//                             minimumSize: Size(double.infinity, 50),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           onPressed: () {/* Navigate to passenger details */},
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildAmenityItem(IconData icon, String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Icon(icon, size: 16, color: Colors.green),
//           SizedBox(width: 8),
//           Text(text, style: TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSafetyItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Icon(Icons.check_circle, size: 16, color: Colors.blue),
//           SizedBox(width: 8),
//           Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSpecialNote(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Icon(Icons.info, size: 16, color: Colors.orange),
//           SizedBox(width: 8),
//           Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
//         ],
//       ),
//     );
//   }
// }