// dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

final Map<String, dynamic> mockAnalytics = {
  "overallProgress": 72,
  "gpa": 3.5,
  "subjects": [
    {"name": "Math", "score": 85},
    {"name": "Physics", "score": 78},
    {"name": "Chemistry", "score": 88},
    {"name": "Biology", "score": 91},
    {"name": "CS", "score": 95},
  ]
};

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GPA Card
            Card(
              elevation: 2,
              child: ListTile(
                title: const Text("Current GPA"),
                trailing: Text(
                  mockAnalytics["gpa"].toString(),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Pie Chart: Course Progress
            const Text("Course Progress", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 40,
                  sections: [
                    PieChartSectionData(
                      value: mockAnalytics["overallProgress"].toDouble(),
                      color: Colors.blue,
                      title: "${mockAnalytics["overallProgress"]}%",
                      radius: 50,
                      titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    PieChartSectionData(
                      value: (100 - mockAnalytics["overallProgress"]).toDouble(),
                      color: Colors.grey[300],
                      title: "",
                      radius: 50,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Bar Chart: Subject Performance
            const Text("Subject Performance", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  barGroups: mockAnalytics["subjects"].map<BarChartGroupData>((subject) {
                    final index = mockAnalytics["subjects"].indexOf(subject);
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: subject["score"].toDouble(),
                          color: Colors.blue,
                          width: 18,
                          borderRadius: BorderRadius.circular(4),
                        )
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          return Text(mockAnalytics["subjects"][value.toInt()]["name"],
                              style: const TextStyle(fontSize: 10));
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
