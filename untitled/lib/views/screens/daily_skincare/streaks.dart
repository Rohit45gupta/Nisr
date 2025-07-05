import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';

class StreaksScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F3F5),
      appBar: AppBar(
        backgroundColor: Color(0xFFF9F3F5),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Streaks",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Today's Goal: 3 streak days",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFf2e6ea),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Streak Days",
                    style: TextStyle(
                      color: Color(0xFF916774),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "2",
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Daily Streak",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Text(
                  "2",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                SizedBox(width: 16),
                Text(
                  "Last 30 Days +100%",
                  style: TextStyle(
                    color: Color(0xFF34A853), // Green color for positive percentage
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFf2e6ea),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                      ),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: [
                            FlSpot(0,0),
                            FlSpot(1, 3),
                            FlSpot(2, 2),
                            FlSpot(3, 4),
                            FlSpot(4, 3),
                            FlSpot(5, 4),
                            FlSpot(6, 3),
                          ],
                          isCurved: true,
                          color: Color(0xFF916774),
                          barWidth: 3,
                          isStrokeCapRound: true,
                          dotData: FlDotData(show: false),
                        ),
                      ],
                      minX: 0,
                      maxX: 6,
                      minY: 0,
                      maxY: 5,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Keep it up! You're on a roll.",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Color(0xFF333333),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFf2e6ea),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {},
              child: Center(
                child: Text(
                  "Get Started",
                  style: TextStyle(color: Color(0xFF333333)),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF916774),
        unselectedItemColor: Color(0xFF916774),
        backgroundColor: Color(0xFFF9F3F5),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Routine",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Streaks",
          ),
        ],
      ),
    );
  }
}