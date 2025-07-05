import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/profile_controller.dart';
import 'home_screen.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());

    return Scaffold(
      body: Obx(() {
        return Container(
          color: Colors.white,
          child: Form(
            key: controller.formKey,
            child: ListView(
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Container(
                      height: 250.0,
                      color: Colors.white,
                      child: Column(
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(left: 20.0, top: 20.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                GestureDetector(
                                  onTap: () => Get.back(),
                                  child: Icon(
                                    Icons.arrow_back_ios,
                                    color: Colors.black,
                                    size: 22.0,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 25.0),
                                  child: Text(
                                    'PROFILE',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20.0,
                                      fontFamily: 'sans-serif-light',
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 20.0),
                            child: Stack(
                              fit: StackFit.loose,
                              children: <Widget>[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Container(
                                      width: 140.0,
                                      height: 140.0,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: controller.imageFile != null
                                              ? FileImage(controller.imageFile!)
                                              : AssetImage("assets/images/as.png")
                                                  as ImageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.only(top: 90.0, right: 100.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      GestureDetector(
                                        onTap: () => controller.pickImage(),
                                        // Image picker on tap
                                        child: CircleAvatar(
                                          backgroundColor: Colors.red,
                                          radius: 25.0,
                                          child: Icon(
                                            Icons.camera_alt,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      color: const Color(0xffFFFFFF),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 25.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            _buildSectionHeader(
                                'Personal Information', controller),
                            _buildTextField(
                                'Name', 'Enter Your Name', controller.name,  TextInputType.name,),
                            _buildTextField(
                                'Email ID', 'Enter Email ID', controller.email,  TextInputType.emailAddress,),
                            _buildTextField('Mobile', 'Enter Mobile Number',
                                controller.mobile , TextInputType.phone,),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildTextField('Pin Code',
                                      'Enter Pin Code', controller.pinCode, TextInputType.phone,),
                                ),
                                Expanded(
                                  child: _buildTextField(
                                      'State', 'Enter State', controller.state,  TextInputType.streetAddress,),
                                ),
                              ],
                            ),
                            // Display location
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25.0, vertical: 10.0),
                              child: Text(
                                'Location: Lat ${controller.location.value?.latitude}, Long ${controller.location.value?.longitude}',
                                style: TextStyle(fontSize: 16.0),
                              ),
                            ),
                            // Fetch location button
                            if (controller.status.value) ...[
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25.0, vertical: 10.0),
                                child: ElevatedButton(
                                  onPressed: () async {
                                    await controller.getCurrentLocation();
                                  },
                                  child: Text('Get Current Location'),
                                ),
                              ),
                            ],
                            if (!controller.status.value)
                              _getActionButtons(controller),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSectionHeader(String title, ProfileController controller) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, right: 25.0, top: 25.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),
          if (controller.status.value) _getEditIcon(controller),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String hint, RxString value,TextInputType? keyboardTyp) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 10.0),
      child: TextFormField(
        keyboardType: keyboardTyp,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
        ),
        enabled: !Get.find<ProfileController>().status.value,
        initialValue: value.value,
        onChanged: (newValue) {
          value.value = newValue;
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _getActionButtons(ProfileController controller) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, right: 25.0, top: 45.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: MaterialButton(
                child: const Text("Save"),
                textColor: Colors.white,
                color: Colors.green,
                onPressed: () async {
                  await controller.saveProfileData();
                  Get.to(() => HomePage(), arguments: {
                    'latitude': controller.location.value?.latitude,
                    'longitude': controller.location.value?.longitude,
                  });
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: MaterialButton(
              child: const Text("Cancel"),
              textColor: Colors.white,
              color: Colors.red,
              onPressed: () {
                controller.status.value = !controller.status.value;
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getEditIcon(ProfileController controller) {
    return IconButton(
      icon: Icon(Icons.edit),
      onPressed: () {
        controller.status.value = !controller.status.value;
      },
    );
  }
}
