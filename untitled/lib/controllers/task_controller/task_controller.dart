import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ImageController extends GetxController {
  var selectedImage = Rxn<XFile>();
  var watermarkText = ''.obs;
  var processedImageUrl = ''.obs;

  final ImagePicker _picker = ImagePicker();

  // Method to pick an image from the gallery
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    selectedImage.value = image;
  }

  // Method to update watermark text
  void updateWatermarkText(String text) {
    watermarkText.value = text;
  }

  // Method to send simple data (unrelated to image processing)
  Future<void> sendData() async {
    final response = await http.post(
      Uri.parse('http://192.168.0.11:5000/api/updateImage'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'message': 'Hello Flask'}),
    );
    if (response.statusCode == 200) {
      print(json.decode(response.body)['status']);
    } else {
      print('Failed to send data');
    }
  }

  // Method to process the image with the watermark text
  // Future<void> processImage() async {
  //   if (selectedImage.value == null || watermarkText.value.isEmpty) return;
  //
  //   final request = http.MultipartRequest(
  //     'POST',
  //     Uri.parse('http://127.0.0.1:5000/api/updateImage'),  // Ensure this matches your Flask API URL and endpoint
  //   );
  //
  //   request.files.add(
  //     await http.MultipartFile.fromPath(
  //       'image',
  //       selectedImage.value!.path,
  //     ),
  //   );
  //   request.fields['text'] = watermarkText.value;
  //
  //   final response = await request.send();
  //
  //   if (response.statusCode == 200) {
  //     final responseData = await response.stream.bytesToString();
  //     final responseJson = jsonDecode(responseData);
  //     processedImageUrl.value = responseJson['processed_image_url'];
  //   } else {
  //     print('Failed with status code: ${response.statusCode}');
  //     // Handle errors, e.g., show a message to the user
  //   }
  // }
}
