import 'package:get/get.dart';

class RoutineController extends GetxController {
  var routineItems = [
    RoutineItem('Cleanser', 'Cetaphil Gentle Skin Cleanser', '8:00 PM', true),
    RoutineItem('Toner', 'Thayers Witch Hazel Toner', '8:02 PM', true),
    RoutineItem('Moisturizer', 'Kiehl\'s Ultra Facial Cream', '8:04 PM', true),
    RoutineItem('Sunscreen', 'Supergoop! Unseen Sunscreen SPF 40', '8:06 PM', true),
    RoutineItem('Lip Balm', 'Glossier Birthday Balm Dotcom', '8:08 PM', true),
  ].obs;
}

class RoutineItem {
  String title;
  String subtitle;
  String time;
  bool completed;

  RoutineItem(this.title, this.subtitle, this.time, this.completed);
}