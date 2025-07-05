// lib/views/screens/passenger_screen/passenger_screen_widget.dart
import 'package:assignment_task/controllers/passenger_controller/passenger_controller.dart';
import 'package:assignment_task/views/screens/bill_screen/bill_screen.dart';
import 'package:assignment_task/views/utils/widgets/custom_divider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PassengerScreenWidget extends StatelessWidget {
  const PassengerScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final PassengerController controller = Get.put(PassengerController());

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTravelInfoCard(),
            SizedBox(height: 16),
            _buildTicketInfoCard(),
            SizedBox(height: 16),
            Text('Passenger Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            _buildPassengerForm('Passenger 1', controller.firstPassengerName, controller.firstPassengerAge, controller.firstPassengerGender),
            SizedBox(height: 16),
            _buildPassengerForm('Passenger 2', controller.secondPassengerName, controller.secondPassengerAge, controller.secondPassengerGender),
            SizedBox(height: 24),
            _buildContinueButton(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildTravelInfoCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Assam Travel Service', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('7:00 AM', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('From', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Icon(Icons.directions_boat, color: Colors.blue),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('3:00 PM', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('To', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            CustomDivider(),
            SizedBox(height: 15),
            Row(
              children: [
                Icon(Icons.person, color: Colors.black),
                SizedBox(width: 8),
                Text('2 Seats', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketInfoCard() {
    return Card(
      color: Colors.redAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your ticket information will be sent on this number',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.person, color: Colors.white),
                      SizedBox(width: 8),
                      Text('9191234589', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ),
            TextButton(
              child: Text('Edit', style: TextStyle(color: Colors.white)),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPassengerForm(String title, RxString nameController, RxString ageController, RxString genderController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        TextField(
          onChanged: (value) => nameController.value = value,
          decoration: InputDecoration(
            hintText: 'Enter your name',
            fillColor: Colors.white,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        SizedBox(height: 4),
        Text('Enter name as per Aadhar', style: TextStyle(color: Colors.grey, fontSize: 12)),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: (value) => ageController.value = value,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter your age',
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: genderController.value,
                decoration: InputDecoration(
                  hintText: 'Select Gender',
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: ['Male', 'Female', 'Other']
                    .map((label) => DropdownMenuItem(
                  child: Text(label),
                  value: label,
                ))
                    .toList(),
                onChanged: (value) => genderController.value = value ?? 'Male',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContinueButton(PassengerController controller) {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        child: Text('Continue'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () async {
          await controller.savePassengerData();
          Get.snackbar("Success", "Passenger data has been saved successfully",borderRadius:10,duration: Duration(seconds: 3),backgroundColor: Colors.transparent,snackPosition: SnackPosition.TOP);
          Get.to(BillScreen());
        },
      ),
    );
  }
}
