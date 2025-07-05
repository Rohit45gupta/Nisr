import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:versatile_assignment_task/controllers/patient_controller/patient_controller.dart';
import 'package:versatile_assignment_task/models/patient_model/patient_model.dart';
import 'package:versatile_assignment_task/views/widget/app_widget.dart';

class PatientDetailsScreen extends StatefulWidget {
  final PatientModel? patient;
  PatientDetailsScreen({this.patient});

  @override
  _PatientDetailsScreenState createState() => _PatientDetailsScreenState();
}

class _PatientDetailsScreenState extends State<PatientDetailsScreen> {
  final PatientController controller = Get.find<PatientController>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool isEmergency = false;
  final TextEditingController medicalConditionController =
      TextEditingController();
  File? imageFile;
  Position? currentPosition;
  AppWidget appWidget = AppWidget();
  final List<String> hospitals = [
    "Shrinivas Hospital",
    "Jay Prabha Medanta Super Specialty Hospital",
    "Nobel Hospital",
    "Rajeshwar Hospital"
  ];
  String? selectedHospital;

  @override
  void initState() {
    super.initState();
    if (widget.patient != null) {
      nameController.text = widget.patient!.name ?? "";
      ageController.text = widget.patient!.age.toString();
      isEmergency = widget.patient!.isEmergency ?? false;
      medicalConditionController.text = widget.patient!.medicalCondition ?? "";

      if (widget.patient!.latitude != null &&
          widget.patient!.longitude != null) {
        currentPosition = Position(
          latitude: widget.patient!.latitude!,
          longitude: widget.patient!.longitude!,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        );
      }
    }
  }

  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        imageFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _getCurrentLocation() async {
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

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    setState(() {
      currentPosition = position;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          widget.patient != null ? 'Edit Patient' : 'Add Patient',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Form(
        key: _form,
        child: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  _pickImage();
                  _getCurrentLocation();
                },
                child: CircleAvatar(
                  backgroundColor: Colors.blueAccent.shade100,
                  radius: 55,
                  child: imageFile == null
                      ?( widget.patient?.imageUrl != null && widget.patient?.imageUrl != ""  )
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(110),
                    child: CachedNetworkImage(
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                      imageUrl: widget.patient!.imageUrl.toString(),
                      placeholder: (context, url) => const Center(
                        child: CupertinoActivityIndicator(),
                      ),
                      errorWidget: (context, url, error) =>
                          Icon(Icons.error),
                    ),
                  )
                      : const Icon(
                    Icons.person_outline,
                    size: 20,
                    color: Colors.white,
                  )
                      :ClipRRect(
                    borderRadius: BorderRadius.circular(110),
                    child: Image.file(imageFile!,fit: BoxFit.cover,width: 110,height: 110, ),
                  )

                  ,
                ),
              ),
              SizedBox(height: 10),
              appWidget.textFormField(
                validator: (p0) {
                  if(p0!.isEmpty){
                    return "Please enter name";
                  }
                  return null;
                },
                  enterYour: 'Enter your name',
                  hintText: 'Name',
                  controller: nameController),
              SizedBox(height: 10),
              appWidget.textFormField(
                  validator: (p0) {
                    if(p0!.isEmpty){
                      return "Please enter age";
                    }
                    return null;
                  },
                  inputType: TextInputType.number,
                  enterYour: 'Enter your age',
                  hintText: 'Age',
                  controller: ageController),
              SizedBox(height: 10),
              appWidget.textFormField(
                  validator: (p0) {
                    if(p0!.isEmpty){
                      return "Please enter condition";
                    }
                    return null;
                  },
                  enterYour: 'Enter your medical condition',
                  hintText: 'Medical Condition',
                  controller: medicalConditionController),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: selectedHospital,
                decoration: InputDecoration(
                  labelText: 'Select Hospital',
                  border: OutlineInputBorder(),
                ),
                items: hospitals.map((hospital) {
                  return DropdownMenuItem(
                    value: hospital,
                    child: Text(hospital),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedHospital = value;
                  });
                },
              ),
              SwitchListTile(
                title: Text('Emergency Case'),
                value: isEmergency,
                onChanged: (bool value) {
                  setState(() {
                    isEmergency = value;
                  });
                },
              ),
              SizedBox(height: 20),
              if (currentPosition != null)
                Text(
                    'Location: ${currentPosition!.latitude}, ${currentPosition!.longitude}'),
              SizedBox(height: 20),
              appWidget.customButton(
                onPressed: () {
                  if(_form.currentState!.validate()){
                  String name = nameController.text;
                  int age = int.tryParse(ageController.text) ?? 0;
                  String medicalCondition = medicalConditionController.text;

                  File? imageFileToSave =
                  imageFile != null ? File(imageFile!.path) : null;

                  controller.savePatientData(
                    name,
                    age,
                    isEmergency,
                    medicalCondition,
                    imageFileToSave!,
                    currentPosition?.latitude,
                    currentPosition?.longitude,
                    selectedHospital,
                  );
                  Get.back();
                }},
                widget: Text(
                    widget.patient != null ? 'Update Patient' : 'Save Patient',
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),

      ),
    );
  }
}
