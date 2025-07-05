import 'package:assignment_task/models/add_boat_model/add_boat_model.dart';
import 'package:assignment_task/views/screens/details_screen/details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class BoatListingCard extends StatelessWidget {
  // final String name;
  // final int capacity;
  // final List<String> photos;
  // final List<String> amenities;
  // final List<String> safetyFeatures;
  // final List<String> meals;
  BoatModel boatModel;

   BoatListingCard({
    required this.boatModel
    // required this.name,
    // required this.capacity,
    // required this.photos,
    // required this.amenities,
    // required this.safetyFeatures,
    // required this.meals,
  });

  @override
  Widget build(BuildContext context) {
    return
      InkWell(
        onTap: (){
          Get.to( DetailsScreen(boatModel: boatModel,));
        },
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Card(
                color: Colors.blueGrey.withOpacity(0.1),
                child: boatModel.photos.isNotEmpty
                    ? Image.network(
                  boatModel.photos.first, // Use the first photo URL
                  fit: BoxFit.cover,
                  height: 250,
                  width: double.infinity,
                )
                    : Placeholder(fallbackHeight: 250),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.person, size: 16),
                      SizedBox(width: 4),
                      Text(
                        '${boatModel.capacity} seats',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${boatModel.name} ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Trip start by 7:10 AM from Hills & journey ends \nby around 1:00 AM.',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
                SizedBox(height: 8),
                Text(
                  '₹ 1500 / Adult',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
        // ),
            ),
      );
  }
}
