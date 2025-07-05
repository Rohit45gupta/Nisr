import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

class VideoController extends GetxController {
  RxDouble uploadProgress = 0.0.obs;
  RxList<Map<String, dynamic>> videoList = <Map<String, dynamic>>[].obs;

  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> uploadVideo() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null) {
      File videoFile = File(result.files.single.path!);
      String fileName = result.files.single.name;

      try {
        UploadTask uploadTask = _storage.ref('videos/$fileName').putFile(videoFile);
        uploadTask.snapshotEvents.listen((taskSnapshot) {
          uploadProgress.value = taskSnapshot.bytesTransferred / taskSnapshot.totalBytes;
        });

        TaskSnapshot snapshot = await uploadTask;
        String downloadUrl = await snapshot.ref.getDownloadURL();

        await _firestore.collection('videos').add({'name': fileName, 'url': downloadUrl});

        Get.snackbar('Success', 'Video uploaded successfully!');
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        uploadProgress.value = 0.0;
      }
    }
  }

  Future<void> fetchVideosWithThumbnails() async {
    QuerySnapshot snapshot = await _firestore.collection('videos').get();
    videoList.value = snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return {'name': data['name'], 'url': data['url']};
    }).toList();
  }

  Future<void> downloadVideo(String url, String fileName) async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;

      // Requesting storage permission
      PermissionStatus permissionStatus = await Permission.manageExternalStorage.request();

      // Log permission status
      print("Permission Status: $permissionStatus");

      if (permissionStatus.isGranted || await Permission.storage.request().isGranted) {
        Directory? directory;

        // For Android 13 and above (Scoped Storage)
        if (androidInfo.version.sdkInt >= 33) {
          directory = await getExternalStorageDirectory();
          if (directory != null) {
            directory = Directory('/storage/emulated/0/Download/'); // Force use of Download folder.
          }
        }
        // For Android 10 to 12 (Scoped Storage)
        else if (androidInfo.version.sdkInt >= 29) {
          directory = Directory('/storage/emulated/0/Download/'); // For Download folder
        }
        // For below Android 10
        else {
          directory = await getExternalStorageDirectory();
        }

        if (directory != null) {
          String filePath = '${directory.path}/$fileName';
          File downloadFile = File(filePath);

          // Download the file from Firebase Storage
          await _storage.refFromURL(url).writeToFile(downloadFile);

          // Scan the file so that it appears in the gallery (for Android < 29)
          if (androidInfo.version.sdkInt < 29) {
            await Process.run(
              'am',
              [
                'broadcast',
                '-a',
                'android.intent.action.MEDIA_SCANNER_SCAN_FILE',
                '-d',
                Uri.file(filePath).toString(),
              ],
            );
          }
          Get.snackbar(
            'Download Complete',
            'Video saved at ${directory.path}.',
            snackPosition: SnackPosition.TOP,
            duration: Duration(seconds: 3),
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          throw 'Unable to access storage.';
        }
      } else {
        print('Permission Denied - Permission was not granted.');
        Get.snackbar(
          'Permission Denied',
          'Storage permission is required to save the video.',
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
