// views/home_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/controllers/task_controller/task_controller.dart';

class HomeScreen extends StatelessWidget {
  final ImageController controller = Get.put(ImageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image Watermark App'),
      ),
      body: ListView(
       children: [
         Padding(
           padding: const EdgeInsets.all(16.0),
           child: Column(
             children: [
               ElevatedButton(
                 onPressed: controller.pickImage,
                 child: Text('Select Image'),
               ),
               Obx(() {
                 return controller.selectedImage.value != null
                     ? Image.file(File(controller.selectedImage.value!.path))
                     : Container();
               }),
               TextField(
                 onChanged: controller.updateWatermarkText,
                 decoration: InputDecoration(labelText: 'Enter watermark text'),
               ),
               ElevatedButton(
                 onPressed: controller.sendData,
                 child: Text('Process Image'),
               ),
               Obx(() {
                 return controller.processedImageUrl.value.isNotEmpty
                     ? Image.network(controller.processedImageUrl.value)
                     : Container();
               }),
             ],
           ),
         ),
       ],
     )
    );
  }
}
