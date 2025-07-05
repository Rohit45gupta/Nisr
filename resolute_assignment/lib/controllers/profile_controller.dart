import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'; // Import Google Maps package

class ProfileController extends GetxController {
  var name = ''.obs;
  var email = ''.obs;
  var mobile = ''.obs;
  var pinCode = ''.obs;
  var state = ''.obs;
  var imageUrl = ''.obs;
  var location = Rx<LatLng?>(null); // Use LatLng type for location
  var status = true.obs; // To control edit mode
  final formKey = GlobalKey<FormState>();
  File? imageFile;

  final picker = ImagePicker();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseStorage storage = FirebaseStorage.instance;

  // Function to pick an image from the gallery
  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      imageFile = File(pickedFile.path);
      update(); // Notify listeners
    }
  }

  // Function to upload the image to Firebase Storage
  Future<void> uploadProfileImage() async {
    if (imageFile != null) {
      try {
        final ref = storage.ref().child('profile_images/${DateTime.now().millisecondsSinceEpoch}.jpg');
        await ref.putFile(imageFile!);
        imageUrl.value = await ref.getDownloadURL();
      } catch (e) {
        Get.snackbar('Error', 'Failed to upload image: ${e.toString()}');
      }
    }
  }

  // Function to get the current location
  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse && permission != LocationPermission.always) {
        return Future.error('Location permissions are denied');
      }
    }

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.best);
    location.value = LatLng(position.latitude, position.longitude);
  }

  // Function to save profile data to Firestore
  Future<void> saveProfileData() async {
    if (formKey.currentState?.validate() ?? false) {
      if (imageFile != null) {
        await uploadProfileImage();
      }

      try {
        await firestore.collection('user').add({
          'name': name.value,
          'email': email.value,
          'mobile': mobile.value,
          'pinCode': pinCode.value,
          'state': state.value,
          'imageUrl': imageUrl.value,
          'location': {
            'latitude': location.value?.latitude,
            'longitude': location.value?.longitude,
          }, // Save location as a map with latitude and longitude
        });
        Get.snackbar('Success', 'Profile data saved successfully');
        status.value = true; // Switch back to view mode
      } catch (e) {
        Get.snackbar('Error', 'Failed to save profile data: ${e.toString()}');
      }
    }
  }
}
