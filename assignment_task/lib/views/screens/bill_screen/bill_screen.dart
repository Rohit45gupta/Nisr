import 'package:assignment_task/controllers/billing_controller/billing_controller.dart';
import 'package:assignment_task/views/utils/widgets/custom_divider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BillScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final BillController controller = Get.put(BillController());

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Add-Ons', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTravelInfoCard(),
              SizedBox(height: 10),
              Text('Additional services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildTransportationOptions(controller),
              SizedBox(height: 10),
              _buildMealSelection(controller),
              SizedBox(height: 10),
              _buildOtherRecommendations(),
              SizedBox(height: 10),
              _buildInsurance(controller),
              SizedBox(height: 10),
              _buildBillBreakdown(),
              SizedBox(height: 10),
              _buildContinueButton(controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTravelInfoCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Assam Travel Service', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('7:00 AM', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('From', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Icon(Icons.directions_boat, color: Colors.blue),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('3:00 PM', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('To', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            CustomDivider(),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.black),
                    SizedBox(width: 5),
                    Text('2 Seats', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ],
                ),
                Text('₹ 2,500', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransportationOptions(BillController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Transportation Options', style: TextStyle(fontWeight: FontWeight.bold)),
        Text('Cab service pickUp and dropOff at Station; driver details will be shared via WhatsApp.', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 10),
        _buildAddOnItem('Private Car (4 Seater)', '₹ 500', controller),
        _buildAddOnItem('Private Car (7 Seater)', '₹ 500', controller),
        _buildAddOnItem('Shared rides', '₹ 500', controller),
      ],
    );
  }

  Widget _buildMealSelection(BillController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Meal Selection', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        _buildMealItem('Breakfast & Snacks', '₹ 500', controller),
        _buildMealItem('Pure Veg Lunch', '₹ 500', controller),
        _buildMealItem('Non Veg Lunch', '₹ 500', controller),
      ],
    );
  }

  Widget _buildOtherRecommendations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Other Recommendations', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 9),
        _buildAddOnItem('Tour Guide', '₹ 1,500', Get.find<BillController>()),
      ],
    );
  }

  Widget _buildInsurance(BillController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAddOnItem('Insurance', "", controller),
        Text('At just ₹ 50 per passenger get:', style: TextStyle(color: Colors.grey)),
        Text('Insurance Coverage', style: TextStyle(fontWeight: FontWeight.bold)),
        Text('Upto ₹ 70,000 on hospitalization &'),
        Text('Upto ₹ 5,00,000 in case of Death/PTD'),
        SizedBox(height: 10),
      ],
    );
  }

  Widget _buildBillBreakdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Bill Breakdown', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.person_outline, color: Colors.grey, size: 17),
            SizedBox(width: 5),
            Text('2 Passenger'),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Adult 1'),
                  Text('₹ 1,500'),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Child 1 (age 3 - 10)'),
                  Text('₹ 1,000'),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 15),
        CustomDivider(),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total (taxes included)', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('₹ 2,500', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildAddOnItem(String title, String price, BillController controller) {
    return Obx(() {
      bool isSelected = controller.selectedTransportation.value == title ||
          controller.selectedMeal.value == title ||
          controller.selectedInsurance.value == (title == 'Insurance');
      return ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 0),
        title: Text(title),
        subtitle: Text(price),
        trailing: Container(
          margin: EdgeInsetsDirectional.all(9),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(Icons.add, color: Colors.white),
            onPressed: () {
              if (title == 'Insurance') {
                controller.selectedInsurance.value = !controller.selectedInsurance.value;
              } else if (price.isNotEmpty) {
                controller.selectedTransportation.value = title;
                controller.selectedMeal.value = title;
              }
            },
          ),
        ),
      );
    });
  }

  Widget _buildMealItem(String title, String price, BillController controller) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 4.0),
      title: Text(title),
      subtitle: Text(price),
      trailing: ElevatedButton(
        child: Text('Add', style: TextStyle(color: Colors.white)),
        onPressed: () {
          controller.selectedMeal.value = title;
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton(BillController controller) {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        child: Text('Continue'),
        onPressed: () {
          controller.saveBillData();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
