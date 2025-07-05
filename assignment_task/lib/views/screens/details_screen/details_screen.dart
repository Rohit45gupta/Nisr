import 'package:assignment_task/models/add_boat_model/add_boat_model.dart';
import 'package:assignment_task/views/screens/details_screen/details_screen_widget.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final BoatModel boatModel;

  DetailsScreen({super.key, required this.boatModel});

  @override
  Widget build(BuildContext context) {
    // Ensure the URL does not contain brackets
    String imageUrl = boatModel.photos.toString().replaceAll(RegExp(r'[\[\]]'), '');

    return Scaffold(
      body: Stack(
        children: [
          // Card(
          //   color: Colors.blueGrey.withOpacity(0.1),
          //   child: boatModel.photos.isNotEmpty
          //       ? Image.network(
          //     boatModel.photos.first, // Use the first photo URL
          //     fit: BoxFit.cover,
          //     height: 250,
          //     width: double.infinity,
          //   )
          //       : Placeholder(fallbackHeight: 250),
          // ),

          DetailsScreenWidget(boatModel: boatModel),
        ],
      ),
    );
  }
}
