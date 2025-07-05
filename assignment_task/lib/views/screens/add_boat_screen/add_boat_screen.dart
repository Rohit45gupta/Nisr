// views/add_boat_screen.dart
import 'package:assignment_task/controllers/add_boat_controller/add_boat_controller.dart';
import 'package:assignment_task/views/utils/widgets/custom_dashed_border.dart';
import 'package:assignment_task/views/utils/widgets/custom_divider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBoatScreen extends StatelessWidget {
  final BoatController controller = Get.put(BoatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("GTM"),
        bottom: PreferredSize(
          preferredSize: Size(context.width, 1),
          child: CustomDivider(gap: 4),
        ),
      ),
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 200,
            color: Colors.white,
            child: ListView(
              children: [
                ListTile(title: Center(child: Text('Dashboard'))),
                const ListTile(title: Center(child: Text('Manage Bookings'))),
                Container(
                  margin: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.blueAccent.withOpacity(0.6)),
                  ),
                  child: ListTile(
                    style: ListTileStyle.values.first,
                    title: Center(child: Text('Manage Boats')),
                    tileColor: Colors.blue,
                    textColor: Colors.white,
                  ),
                ),
                ListTile(title: Center(child: Text('Manage meals'))),
                ListTile(title: Center(child: Text('Manage pricing'))),
              ],
            ),
          ),
          // Main content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Form(
                key: controller.formKey,  // Use the public getter
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [Divider()]),
                    Text('Add boat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 20),
                    Divider(height: 0, color: Colors.grey),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: controller.boatNameController,
                      decoration: InputDecoration(
                        labelText: 'Enter the name of boat',
                        hintText: 'Enter the name of the boat',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the boat name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: controller.boatCapacityController,
                      decoration: InputDecoration(
                        labelText: 'Capacity',
                        hintText: 'Enter number of seats on the boat',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the capacity';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    Text('Photos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Upload photos of your boat'),
                    SizedBox(height: 10),
                    GestureDetector(
                      onTap: () async {
                        await controller.selectPhotos();
                      },
                      child: CustomDashedBorderContainer(),
                    ),
                    SizedBox(height: 20),
                    Text('Amenities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Select the amenities available on your boat to enhance passenger comfort and experience.'),
                    _buildCheckboxWithLabel('Clean Restrooms', controller.selectedAmenities),
                    _buildCheckboxWithLabel('Comfortable Seating arrangements', controller.selectedAmenities),
                    _buildCheckboxWithLabel('Onboard Dining', controller.selectedAmenities),
                    _buildCheckboxWithLabel('Wi-Fi Access', controller.selectedAmenities),
                    _buildCheckboxWithLabel('Entertainment System', controller.selectedAmenities),
                    _buildCheckboxWithLabel('Air Conditioning/Climate Control', controller.selectedAmenities),
                    SizedBox(height: 20),
                    Text('Safety Features', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Select the safety features available on your boat to enhance passenger safety.'),
                    _buildCheckboxWithLabel('Life jacket provided to all passengers', controller.selectedSafetyFeatures),
                    _buildCheckboxWithLabel('Emergency medical Kit onboard', controller.selectedSafetyFeatures),
                    SizedBox(height: 20),
                    Text('Meals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Select the available meals on your boat.'),
                    _buildCheckboxWithLabel('Veg/Non-veg', controller.selectedMeals),
                    _buildCheckboxWithLabel('Pure Veg', controller.selectedMeals),
                    SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        MaterialButton(
                          color: Colors.blue,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          child: Text('Save', style: TextStyle(color: Colors.white)),
                          onPressed: () async {
                            if (controller.formKey.currentState!.validate()) {
                              await controller.saveBoatData();
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxWithLabel(String label, RxList<String> selectedList) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Obx(() => Row(
        children: [
          Checkbox(
            value: selectedList.contains(label),
            onChanged: (bool? value) {
              if (value != null) {
                if (value) {
                  selectedList.add(label);
                } else {
                  selectedList.remove(label);
                }
              }
            },
          ),
          Expanded(child: Text(label)),
        ],
      )),
    );
  }
}
