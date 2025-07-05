import 'package:flutter/material.dart';
import 'package:software_lab_assignment/views/screens/signup_screen/signup_confirmation.dart';
import 'package:software_lab_assignment/views/utils/color.dart';


class BusinessHoursScreen extends StatelessWidget {
  const BusinessHoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var appColor = AppColor();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FarmerEats',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Signup 4 of 4',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Business Hours',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Choose the hours your farm is open for pickups.\nThis will allow customers to order deliveries.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 24),
            // Days of the Week
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _DayButton(day: 'M', selected: true),
                _DayButton(day: 'T', selected: true),
                _DayButton(day: 'W', selected: true),
                _DayButton(day: 'Th', selected: false),
                _DayButton(day: 'F', selected: false),
                _DayButton(day: 'S', selected: false),
                _DayButton(day: 'Su', selected: false),
              ],
            ),
            SizedBox(height: 24),
            // Time Slots (Using Expanded for Flexibility)
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _TimeSlotButton(
                          time: '8:00am - 10:00am', selected: true),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: _TimeSlotButton(
                          time: '10:00am - 1:00pm', selected: true),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _TimeSlotButton(
                          time: '1:00pm - 4:00pm', selected: false),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: _TimeSlotButton(
                          time: '4:00pm - 7:00pm', selected: false),
                    ),
                  ],
                ),
                SizedBox(height: 12),
              ],
            ),
            Row(
              children: [
                _TimeSlotButton(
                    time: '10:00am - 1:00pm', selected: false),
              ],
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignupConfirmation(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(appColor.buttonColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                    padding: EdgeInsets.symmetric(
                        vertical: 16, horizontal: 80), // Adjust width as needed
                  ),
                  child: Text(
                    'Submit',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Custom widget for day buttons
class _DayButton extends StatelessWidget {
  final String day;
  final bool selected;

  _DayButton({required this.day, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: selected ? Color(0xFFE57373) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected ? Color(0xFFFFCDD2) : Colors.grey[600]!,
        ),
      ),
      child: Center(
        child: Text(
          day,
          style: TextStyle(
            color: selected ? Colors.black : Colors.grey[600],
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

// Custom widget for time slot buttons
class _TimeSlotButton extends StatelessWidget {
  final String time;
  final bool selected;

  _TimeSlotButton({required this.time, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? Color(0xFFf9c568) : Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          time,
          style: TextStyle(
            color: selected ? Colors.black : Colors.black,
            fontSize: 16,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
