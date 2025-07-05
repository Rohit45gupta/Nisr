import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:versatile_assignment_task/models/patient_model/patient_model.dart';

class PatientController extends GetxController {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  var patients = <PatientModel>[].obs;
var isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    fetchPatients();
  }

  Future<void> addPatient(PatientModel patient) async {
    try {
      await firestore.collection('patients').add(patient.toJson());
    } catch (e) {
      print("Error adding patient: $e");
    }
  }

  Future<void> fetchPatients() async {
    isLoading.value =true;
    try {
     firestore.collection('patients').snapshots().listen((snapshot) {
        patients.value = snapshot.docs.map((doc) => PatientModel.fromJson(doc.data())).toList();
      },);
    } catch (e) {
      print("Error fetching patients: $e");
    }
    isLoading.value =false;
  }

  Future<Position> getUserLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied');
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  Future<String> downloadImageUrl({required File image}) async {
    try {
      final imageName = DateTime.now().millisecondsSinceEpoch.toString();
      final storageRef = FirebaseStorage.instance.ref().child('patients/$imageName.jpg');
      final uploadTask = storageRef.putFile(image);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      throw Exception('Failed to upload image');
    }
  }

  void savePatientData(
      String name,
      int age,
      bool isEmergency,
      String medicalCondition,
      File image,
      double? latitude,
      double? longitude,
      String? hospitalName
      ) async {
    try {
      final imageUrl = await downloadImageUrl(image: image);

      final newPatient = PatientModel(
        name: name,
        age: age,
        isEmergency: isEmergency,
        medicalCondition: medicalCondition,
        imageUrl: imageUrl,
        latitude: latitude,
        longitude: longitude,
        hospitalName: hospitalName,
      );

      await addPatient(newPatient);
    } catch (e) {
      print('Error saving patient data: $e');
    }
  }

}
