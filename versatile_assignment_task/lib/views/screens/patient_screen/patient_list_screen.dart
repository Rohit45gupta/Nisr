import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:versatile_assignment_task/controllers/patient_controller/patient_controller.dart';
import 'package:versatile_assignment_task/views/screens/patient_screen/patient_details_screen.dart';

class PatientListScreen extends StatelessWidget {
   PatientListScreen({super.key});
  final PatientController controller = Get.put(PatientController());

  Future<void> _openMap(double latitude, double longitude) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text('Patient List', style: TextStyle(color: Colors.white)),
      ),
      body: Obx(() {
        if(controller.isLoading.value){
          return Center(child: CupertinoActivityIndicator(),);
        }
        if (controller.patients.isEmpty) {
          return const Center(child: Text('No patients found.'));
        }
        return ListView.builder(
          itemCount: controller.patients.length,
          itemBuilder: (context, index) {
            final patient = controller.patients[index];
            return Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
              ),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CachedNetworkImage(
                    width: 50,
                    height: 50,
                    imageUrl: patient.imageUrl.toString(),
                    placeholder: (context, url) => Center(child: CupertinoActivityIndicator(),),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
                ),
                title: Text(patient.name ?? ""),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        '${patient.age} years - ${patient.medicalCondition ?? ""}'),
                    if (patient.latitude != null && patient.longitude != null)
                      GestureDetector(
                        onTap: () {
                          _openMap(patient.latitude!, patient.longitude!);
                        },
                        child: Text(
                            'Location: ${patient.latitude}, ${patient.longitude}',
                            style: const TextStyle(color: Colors.blue)),
                      ),
                  ],
                ),
                trailing: Icon(patient.isEmergency == true
                    ? Icons.warning
                    : Icons.check),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          Get.to(PatientDetailsScreen());
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
