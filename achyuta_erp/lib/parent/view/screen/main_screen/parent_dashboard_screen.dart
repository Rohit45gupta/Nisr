import 'package:achyuta_erp/parent/view/screen/widgets/parent_appbar_widget.dart';
import 'package:achyuta_erp/parent/view/screen/widgets/parent_custom_drawer.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ParentDashboardScreen extends StatelessWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> months = ['Jan', 'Feb', 'Mar', 'Apr', 'May','Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      drawer: ParentCustomDrawer(),
      appBar: ParentAppbarWidget(appBarText: "Dashboard",
        onPressed: () {
          scaffoldKey.currentState?.openDrawer();
          },
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'assets/images/app_background_image.jpg',
            fit: BoxFit.cover,
          ),
          ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Circular Chart Card with elevation and padding
                    Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      elevation: 5, // Add elevation for shadow
                      child: Padding(
                        padding: const EdgeInsets.all(
                            12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Your Progress',
                                    style: TextStyle(
                                        fontSize: 18, fontWeight: FontWeight.bold)),
                                DropdownButton(
                                  value: 'Jan',
                                  items: months
                                      .map((e) =>
                                      DropdownMenuItem(value: e, child: Text(e)))
                                      .toList(),
                                  onChanged: (value) {},
                                ),
                              ],
                            ),
                            Divider(),
                            Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: MediaQuery.of(context).size.height * 0.3,
                                    child: SfCircularChart(
                                      annotations: <CircularChartAnnotation>[
                                        CircularChartAnnotation(
                                          // radius: String.fromCharCode(55),
                                          widget: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: const [
                                              Text('0.26%', style: TextStyle(fontSize: 33, fontWeight: FontWeight.bold, color: Colors.teal)),
                                            ],
                                          ),
                                        )
                                      ],
                                      series: <CircularSeries>[
                                        DoughnutSeries<_ChartData, String>(
                                          dataSource: [
                                            _ChartData('Present', 0.26),
                                            _ChartData('Absent', 0.74),
                                            _ChartData('Not Available', 0.0),
                                          ],
                                          pointColorMapper: (data, _) =>
                                          data.category == 'Present'
                                              ? Colors.teal
                                              : Colors.orange,
                                          xValueMapper: (data, _) => data.category,
                                          yValueMapper: (data, _) => data.percentage,
                                          innerRadius: '80%',
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _buildLegend(Colors.teal, 'Present'),
                                      _buildLegend(Colors.orange, 'Absent'),
                                      _buildLegend(Colors.blue, 'Not Available'),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      elevation: 5,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Yearly Attendance Summary',
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                DropdownButton(
                                  value: '2025',
                                  items: ['2021', '2022', '2023', '2024', '2025']
                                      .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                                  onChanged: (value) {},
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Divider(),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.3,
                              width: double.infinity,
                              child: SfCartesianChart(
                                primaryXAxis: CategoryAxis(
                                  labelRotation: 41,
                                  labelIntersectAction: AxisLabelIntersectAction
                                      .none,
                                  labelStyle: TextStyle(
                                      fontSize: 12),
                                  interval:
                                  1,
                                ),
                                primaryYAxis: NumericAxis(
                                    minimum: 0, maximum: 100, interval: 20),
                                series: <CartesianSeries<dynamic, dynamic>>[
                                  LineSeries<_ChartData, String>(
                                    dataSource: [
                                      _ChartData('January', 10),
                                      _ChartData('February', 40),
                                      _ChartData('March', 60),
                                      _ChartData('April', 45),
                                      _ChartData('May', 90),
                                      _ChartData('June', 60),
                                      _ChartData('July', 40),
                                      _ChartData('August', 80),
                                      _ChartData('September  ', 20),
                                      _ChartData('October', 70),
                                      _ChartData('November', 55),
                                      _ChartData('December', 67),
                                    ],
                                    xValueMapper: (data, _) => data.category,
                                    yValueMapper: (data, _) => data.percentage,
                                    markerSettings:
                                    const MarkerSettings(isVisible: true),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      )
    );
  }

  Widget _buildLegend(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(text),
        const SizedBox(width: 10),
      ],
    );
  }
}

class _ChartData {
  final String category;
  final double percentage;

  _ChartData(this.category, this.percentage);
}
