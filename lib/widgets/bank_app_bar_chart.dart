import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BankAppBarChart extends StatelessWidget {
  const BankAppBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    final chartData = [
      {'day': '15 Feb', 'toY': 15},
      {'day': '16 Feb', 'toY': 30},
      {'day': '17 Feb', 'toY': 25},
      {'day': '18 Feb', 'toY': 44},
    ];

    final chartData2 = [
      {'day': '15 Feb', 'toY': 20},
      {'day': '16 Feb', 'toY': 40},
      {'day': '17 Feb', 'toY': 30},
      {'day': '18 Feb', 'toY': 50},
    ];
    return AspectRatio(
      aspectRatio: 2.0,
      child: BarChart(
        BarChartData(
          maxY: 100,

          // * BARS
          barGroups: [
            for (int i = 0; i < chartData2.length; i++)
              BarChartGroupData(
                barsSpace: 8,
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: (chartData[i]['toY'] as num).toDouble(),
                    color: Colors.black45,
                    width: 10,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  BarChartRodData(
                    toY: (chartData2[i]['toY'] as num).toDouble(),
                    color: Colors.black,
                    width: 10,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                ],
              ),
          ],

          // * GRID
          gridData: FlGridData(show: false),
          borderData: FlBorderData(
            show: true,
            border: const Border(
              bottom: BorderSide(color: Colors.black, width: 0.5),
              left: BorderSide.none,
              right: BorderSide.none,
              top: BorderSide.none,
            ),
          ),

          // * LABELS (LEFT, RIGHT , TOP, BOTTOM)
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (double value, TitleMeta meta) {
                  final index = value.toInt();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      (index >= 0 && index < chartData2.length
                              ? chartData2[index]['day']
                              : '')
                          .toString(),
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                  );
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
        ),
      ),
    );
  }
}
