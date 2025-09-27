import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BankAppPieChart extends StatelessWidget {
  const BankAppPieChart({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.0,
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: PieChart(
          PieChartData(
            centerSpaceRadius: 50,
            sections: [
              PieChartSectionData(value: 10, color: Colors.grey),
              PieChartSectionData(value: 20, color: Colors.grey[200]),
              PieChartSectionData(value: 30, color: Colors.grey[400]),
              PieChartSectionData(value: 40, color: Colors.grey[600]),
              PieChartSectionData(value: 50, color: Colors.grey[800]),
            ],
          ),
        ),
      ),
    );
  }
}
