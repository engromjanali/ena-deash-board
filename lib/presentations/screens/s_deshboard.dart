import 'package:deash_board/core/constants/extentions/w_extention.dart';
import 'package:deash_board/core/constants/keys.dart';
import 'package:deash_board/core/constants/my_dimention.dart';
import 'package:deash_board/core/controller/c_theme.dart';
import 'package:deash_board/presentations/screens/test.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SDeshboard extends StatefulWidget {
  const SDeshboard({super.key});

  @override
  State<SDeshboard> createState() => _SDeshboardState();
}

class _SDeshboardState extends State<SDeshboard> {
  final cTheme = Get.find<CTheme>();
  List<Map<String, dynamic>> list = [
    {Keys.title: "Totla Revenue", Keys.displayText: "240142"},
    {
      Keys.title: "Ticket Sould",
      Keys.displayText: "240142",
      Keys.list: [
        {Keys.color: Colors.amber, Keys.label: "online", Keys.val: 234},
        {Keys.color: Colors.red, Keys.label: "cesh", Keys.val: 32},
      ],
    },
    {Keys.title: "Passenger Traveling Now", Keys.displayText: "18098"},
    {
      Keys.title: "Vehicle Status",
      Keys.list: [
        {Keys.color: Colors.amber, Keys.label: "Active Bus", Keys.val: 2},
        {Keys.color: Colors.red, Keys.label: "Inactive Bus", Keys.val: 3},
        {
          Keys.color: Colors.green,
          Keys.label: "Out of service Bus",
          Keys.val: 4,
        },
        {Keys.color: Colors.black, Keys.label: "On Mantanance", Keys.val: 5},
        {Keys.color: Colors.blue, Keys.label: "Available", Keys.val: 10},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: IconButton(
        onPressed: () {
          cTheme.update();
          Get.to(() => WebSocketDemo());
        },
        icon: Icon(Icons.update),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // first row
            GridView.builder(
              shrinkWrap: true,
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 1.2,
                mainAxisSpacing: MyDimension.spaceX,
                crossAxisSpacing: MyDimension.spaceY,
              ),
              itemBuilder: (context, index) {
                return _getCard(
                  title: list[index][Keys.title].toString(),
                  display: list[index][Keys.displayText],
                  list: list[index][Keys.list] ?? [],
                );
              },
            ),

            // row 2
            IntrinsicHeight(
              child: Row(
                spacing: MyDimension.spaceX,
                children: [
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(
                          MyDimension.borderRadius,
                        ),
                      ),
                      margin: EdgeInsets.all(0),
                      child: SizedBox(
                        width: 0.5.sw,
                        height: (0.25.sw) / 1.2,
                        child: _lineChart().padX(val: 30).padY(),
                      ),
                    ),
                  ),

                  // vehicle assigned
                  Expanded(
                    child: Row(
                      spacing: MyDimension.spaceX,
                      children: [
                        Expanded(
                          child: _getCard(
                            title: "Veicle Assigned",
                            display: "15",
                          ),
                        ),
                        // vehicle assigned
                        Expanded(
                          child: _getCard(
                            title: "Veicle Assigned",
                            child: Row(
                              spacing: MyDimension.spaceX,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      "234",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall!
                                          .copyWith(color: Colors.green),
                                    ),
                                    Text("Assigned"),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      "234",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall!
                                          .copyWith(color: Colors.amber),
                                    ),
                                    Text("Unassigned"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ).padY(),
            ),

            // row 3
            Row(
              spacing: MyDimension.spaceX,
              children: [
                Expanded(
                  child: Row(
                    spacing: MyDimension.spaceX,
                    children: [
                      // barchart
                      Expanded(
                        child: SizedBox(
                          height: (0.25.sw) / 1.2,
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(
                                MyDimension.borderRadius,
                              ),
                            ),
                            margin: EdgeInsets.all(0),
                            child: _barChart(
                              title: "Occupency Per Rute",
                            ).padAll(),
                          ),
                        ),
                      ),

                      Expanded(
                        child: SizedBox(
                          height: (0.25.sw) / 1.2,
                          child: _getEmployeeStatus(
                            title: "Employee Status",
                            list: [
                              {
                                Keys.color: Colors.amber,
                                Keys.label: "driver",
                                Keys.present: 3,
                                Keys.absent: 1,
                              },
                              {
                                Keys.color: Colors.red,
                                Keys.label: "Superviser",
                                Keys.present: 3,
                                Keys.absent: 1,
                              },
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SizedBox(
                    height: (0.25.sw) / 1.2,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(
                          MyDimension.borderRadius,
                        ),
                      ),
                      margin: EdgeInsets.all(0),
                      child: Row(
                        children: [
                          Expanded(
                            child: _barChart(title: "Fuel Cost").padAll(),
                          ),
                          Expanded(
                            child: _getWithoutCard(
                              title: "Total Expance",
                              list: [
                                {
                                  Keys.color: Colors.amber,
                                  Keys.label: "driver",
                                  Keys.present: 3,
                                  Keys.absent: 1,
                                },
                                {
                                  Keys.color: Colors.red,
                                  Keys.label: "Superviser",
                                  Keys.present: 3,
                                  Keys.absent: 1,
                                },
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // 4th row
            Row(
              spacing: MyDimension.spaceX,
              children: [
                // barchart
                Expanded(
                  child: SizedBox(
                    // color: Colors.red,
                    height: (0.25.sw) / 1.2,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(
                          MyDimension.borderRadius,
                        ),
                      ),
                      margin: EdgeInsets.all(0),
                      child: _barChart(
                        title: "Service Cost",
                        isTransformText: true,
                        maxY: 700,
                      ).padAll(),
                    ),
                  ),
                ),

                Expanded(
                  child: SizedBox(width: 0.25.sw, height: (0.25.sw) / 1.2),
                ),
                Expanded(
                  child: SizedBox(
                    height: (0.25.sw) / 1.2,
                    child: _getCard(
                      title: "Stoks",
                      list: [
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "Stok In",
                          Keys.val: 234,
                        },
                        {
                          Keys.color: Colors.red,
                          Keys.label: "Stok Out",
                          Keys.val: 32,
                        },
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: (0.25.sw) / 1.2,
                    child: _getCard(
                      title: "Reminder",
                      list: [
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "leagle doc soon expire",
                          Keys.val: 234,
                        },
                        {
                          Keys.color: Colors.red,
                          Keys.label: "legal doc expired",
                          Keys.val: 32,
                        },
                      ],
                    ),
                  ),
                ),
              ],
            ).padY(),

            // row 5
            IntrinsicHeight(
              child: Row(
                spacing: MyDimension.padX,
                children: [
                  Expanded(
                    child: _ratingSection(
                      headerText: "Top 5 perfoming Route",
                      title1: "Route",
                      title2: "Ticket Sould",
                      title3: "Revinue",
                      list: [
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "Route A",
                          Keys.present: 3,
                          Keys.absent: 81,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "Route B",
                          Keys.present: 3,
                          Keys.absent: 1,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "Route C",
                          Keys.present: 3,
                          Keys.absent: 14,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "Route D",
                          Keys.present: 3,
                          Keys.absent: 1,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "Route E",
                          Keys.present: 3,
                          Keys.absent: 1,
                        },
                      ],
                    ),
                  ),
                  Expanded(
                    child: _ratingSection(
                      headerText: "Top 5 perfoming Route",
                      title1: "Company",
                      title2: "Ravinue",
                      title3: "Avocace",
                      list: [
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "dricomapny A",
                          Keys.present: 5,
                          Keys.absent: 1,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "dricomapny B",
                          Keys.present: 3,
                          Keys.absent: 1,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "dricomapny C",
                          Keys.present: 43,
                          Keys.absent: 8,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "dricomapny D",
                          Keys.present: 3,
                          Keys.absent: 1,
                        },
                        {
                          Keys.color: Colors.amber,
                          Keys.label: "dricomapny E",
                          Keys.present: 33,
                          Keys.absent: 10,
                        },
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // const SizedBox(height: 16),
            // // Legend
            // Wrap(
            //   spacing: 16,
            //   runSpacing: 8,
            //   children: [
            //     _buildLegendItem('Route A: 89%', Colors.blue[800]!),
            //     _buildLegendItem('Route B: 83%', Colors.green[700]!),
            //     _buildLegendItem('Route C: 79%', Colors.orange[700]!),
            //     _buildLegendItem('Route D: 75%', Colors.purple[700]!),
            //     _buildLegendItem('Route E: 72%', Colors.red[700]!),
            //   ],
            // ),
          ],
        ).padAll(),
      ),
    );
  }

  Widget _getWithoutCard({
    required String title,
    String? display,
    List<Map<String, dynamic>> list = const [],
    Widget? child,
  }) {
    return Column(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (display != null)
                Text(
                  display,
                  style: Theme.of(context).textTheme.titleLarge,
                ).padY(),
              if (child != null) child.padY(),
              ...list.map((item) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      spacing: 5.sp,
                      children: [
                        Icon(
                          Icons.circle,
                          size: 13.sp,
                          color: item[Keys.color],
                        ),
                        Text(
                          item[Keys.label].toString(),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ).padY(val: 5),
                    Text(
                      item[Keys.val].toString(),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ],
    ).padAll();
  }

  Widget _getCard({
    required String title,
    String? display,
    List<Map<String, dynamic>> list = const [],
    Widget? child,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(MyDimension.borderRadius),
      ),
      margin: EdgeInsets.all(0),
      child: Column(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (display != null)
                  Text(
                    display,
                    style: Theme.of(context).textTheme.titleLarge,
                  ).padY(),
                if (child != null) child.padY(),
                ...list.map((item) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 5.sp,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 13.sp,
                            color: item[Keys.color],
                          ),
                          Text(
                            item[Keys.label].toString(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ).padY(val: 5),
                      Text(
                        item[Keys.val].toString(),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ).padAll(),
    );
  }

  Widget _getEmployeeStatus({
    required String title,
    List<Map<String, dynamic>> list = const [],
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(MyDimension.borderRadius),
      ),
      margin: EdgeInsets.all(0),
      child: Column(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox.shrink(),
                    Row(
                      spacing: 5.sp,
                      children: [
                        Text(
                          "P",
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall!.copyWith(color: Colors.green),
                        ),
                        Text(
                          "A",
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall!.copyWith(color: Colors.red),
                        ),
                      ],
                    ),
                  ],
                ),
                ...list.map((item) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 5.sp,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 13.sp,
                            color: item[Keys.color],
                          ),
                          Text(
                            item[Keys.label].toString(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ).padY(val: 5),

                      Row(
                        spacing: MyDimension.spaceX,
                        children: [
                          Text(
                            item[Keys.present].toString(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            item[Keys.absent].toString(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ).padAll(),
    );
  }

  Widget _barChart({
    double maxY = 100,
    required String title,
    bool isTransformText = false,
  }) {
    return Column(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        Expanded(
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: maxY,

              // tool tips data
              barTouchData: BarTouchData(
                enabled: true,
                touchTooltipData: BarTouchTooltipData(
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    return BarTooltipItem(
                      '${rod.toY}%',
                      const TextStyle(color: Colors.red),
                    );
                  },
                ),
              ),

              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      var routes = isTransformText
                          ? [
                              'Route A',
                              'Route B',
                              'Route C',
                              'Route D',
                              'Route E',
                            ]
                          : ['A', 'B', 'C', 'D', 'E'];
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Transform.rotate(
                          angle: isTransformText ? -45 : 0,
                          child: Text(
                            routes[value.toInt()],
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      );
                    },
                    reservedSize: 50.w,
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        '${value.toInt()}${isTransformText ? "K" : "%"}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      );
                    },
                    reservedSize: 35.w,
                    interval: maxY / 5,
                  ),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: maxY / 5,
              ),
              borderData: FlBorderData(
                show: true,
                border: Border.all(color: Colors.grey[300]!, width: 1),
              ),
              barGroups: [
                BarChartGroupData(
                  x: 0,
                  barRods: [
                    BarChartRodData(
                      toY: 72,
                      width: 20.w,
                      color: Colors.green[700],
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ],
                ),
                BarChartGroupData(
                  x: 1,
                  barRods: [
                    BarChartRodData(
                      toY: 72,
                      width: 20.w,
                      color: Colors.yellow[700],
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ],
                ),
                BarChartGroupData(
                  x: 2,
                  barRods: [
                    BarChartRodData(
                      toY: 72,
                      width: 20.w,
                      color: Colors.blue[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
                BarChartGroupData(
                  x: 3,
                  barRods: [
                    BarChartRodData(
                      toY: 72,
                      width: 20.w,
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
                BarChartGroupData(
                  x: 4,
                  barRods: [
                    BarChartRodData(
                      toY: 72,
                      width: 20.w,
                      color: Colors.blueGrey[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _lineChart() {
    return LineChart(
      duration: Duration(seconds: 2),
      LineChartData(
        maxY: 100,
        minY: 0,

        // X Axis Configuration
        titlesData: FlTitlesData(
          // Bottom titles (X axis)
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 1, // Show title every 1 units
              getTitlesWidget: (value, meta) {
                // Custom X axis labels
                final months = [
                  'Route A',
                  'Route B',
                  'Route C',
                  'Route D',
                  'Route E',
                ];
                if (value.toInt() < months.length) {
                  return Text(
                    months[value.toInt()],
                    style: Theme.of(context).textTheme.bodySmall,
                  );
                }
                return Text('');
              },
            ),
          ),

          // Left titles (Y axis)
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              minIncluded: false,
              // maxIncluded: false,
              reservedSize: 30.w, // to show the x-indicate value in left frame
              interval: 20, // Show title every 5 units
              getTitlesWidget: (value, meta) {
                // Custom Y axis labels
                return Text(
                  '${value.toInt()}%',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              },
            ),
          ),

          // Hide right and top titles
          rightTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false, reservedSize: 0),
          ),
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false, reservedSize: 0),
          ),
        ),

        // Grid configuration
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 20,
          getDrawingHorizontalLine: (val) {
            // val == 20, 40, 60 mean each interval
            return FlLine(color: Colors.grey.shade300, strokeWidth: 1);
          },
        ),

        // Border configuration
        borderData: FlBorderData(show: false),

        // lineTouchData: LineTouchData(
        //       touchTooltipData: LineTouchTooltipData(
        //         getTooltipItems: (touchedSpots) {
        //           return touchedSpots.map((touchedSpot) {
        //             return LineTooltipItem(
        //               '${touchedSpot.y}\n${touchedSpot.x}',
        //               const TextStyle(color: Colors.white),
        //             );
        //           }).toList();
        //         },
        //       ),
        //       // Custom touch callback
        //       handleBuiltInTouches: true,
        //       getTouchedSpotIndicator: (LineChartBarData barData, List<int> spotIndexes) {
        //         return spotIndexes.map((index) {
        //           return TouchedSpotIndicatorData(
        //             FlLine(color: Colors.red, strokeWidth: 2),
        //             FlDotData(
        //               getDotPainter: (spot, percent, barData, index) {
        //                 return FlDotCirclePainter(
        //                   radius: 8,
        //                   color: Colors.white,
        //                   strokeWidth: 3,
        //                   strokeColor: Colors.red,
        //                 );
        //               },
        //             ),
        //           );
        //         }).toList();
        //       },
        //     ),

        // Line data
        lineBarsData: [
          LineChartBarData(
            dotData: FlDotData(show: true),
            isCurved: true,
            curveSmoothness: 0.80,
            color: Colors.blue,
            barWidth: 2.w,
            preventCurveOverShooting: true,
            preventCurveOvershootingThreshold: 0,
            belowBarData: BarAreaData(
              color: Colors.amber[100],
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.blue.shade100, Colors.transparent],
              ),
              cutOffY: 0, // color will where Y == given value.
              applyCutOffY: true,
            ),

            spots: [
              FlSpot(0, 35),
              FlSpot(1, 45),
              FlSpot(2, 60),
              FlSpot(3, 68),
              FlSpot(4, 60),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ratingSection({
    required String headerText,
    required String title1,
    required String title2,
    required String title3,
    required List<Map<String, dynamic>> list,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(MyDimension.borderRadius),
      ),

      margin: EdgeInsets.all(0),
      child: Column(
        children: [
          Text(headerText, style: Theme.of(context).textTheme.titleMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title1,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Expanded(
                child: Text(
                  title2,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Expanded(
                child: Text(
                  title3,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          Divider(height: 1.w),
          ...list.map((item) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item[Keys.label].toString(),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item[Keys.present].toString(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item[Keys.absent].toString(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ).padY(val: 5),
                list.last != item ? Divider(height: 1) : SizedBox.shrink(),
              ],
            );
          }),
        ],
      ).padAll(),
    );
  }
}
