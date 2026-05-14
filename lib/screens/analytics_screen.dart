import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/report_service.dart';
import '../models/report.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Get real data from your service
    List<Report> allReports = ReportService().getAllReports();

    // 2. Count incidents per barangay
    Map<String, int> counts = {};
    for (var report in allReports) {
      counts[report.barangay] = (counts[report.barangay] ?? 0) + 1;
    }

    // 3. Sort by count descending
    var sortedEntries = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    List<String> barangayNames = sortedEntries.map((e) => e.key).toList();
    List<int> barangayCounts = sortedEntries.map((e) => e.value).toList();

    // 4. Count by department
    Map<String, int> deptCounts = {'PNP': 0, 'BFP': 0, 'MDRRMO': 0};
    for (var report in allReports) {
      if (deptCounts.containsKey(report.category)) {
        deptCounts[report.category] = deptCounts[report.category]! + 1;
      }
    }

    // 5. Calculate statistics
    int totalIncidents = allReports.length;
    String highestBarangay = barangayNames.isNotEmpty ? barangayNames.first : 'N/A';
    int highestCount = barangayCounts.isNotEmpty ? barangayCounts.first : 0;
    String mostActiveDept = deptCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Incident Analytics Dashboard"),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER STATS CARDS
            Row(
              children: [
                _buildStatCard(
                  "Total Incidents",
                  totalIncidents.toString(),
                  Icons.warning_amber,
                  Colors.red,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  "Highest Risk Area",
                  highestBarangay.length > 8
                      ? "${highestBarangay.substring(0, 8)}..."
                      : highestBarangay,
                  Icons.location_on,
                  Colors.orange,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  "Most Active Dept",
                  mostActiveDept,
                  Icons.local_fire_department,
                  Colors.blue,
                ),
              ],
            ),
            const SizedBox(height: 30),

            // BAR CHART - INCIDENTS BY BARANGAY
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Incidents by Barangay",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Top ${barangayNames.length} barangays with emergency reports",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 300,
                    child: barangayNames.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.bar_chart, size: 60, color: Colors.grey),
                                SizedBox(height: 16),
                                Text(
                                  "No data available to display chart.",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: barangayCounts.isEmpty
                                  ? 5
                                  : barangayCounts.first.toDouble() + 2,
                              minY: 0,
                              barGroups: List.generate(
                                barangayNames.length > 10 ? 10 : barangayNames.length,
                                (index) {
                                  return BarChartGroupData(
                                    x: index,
                                    barRods: [
                                      BarChartRodData(
                                        toY: barangayCounts[index].toDouble(),
                                        color: _getBarColor(index),
                                        width: 18,
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(6),
                                          topRight: Radius.circular(6),
                                        ),
                                        backDrawRodData: BackgroundBarChartRodData(
                                          show: true,
                                          toY: barangayCounts.first.toDouble() + 2,
                                          color: Colors.grey[100],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 40,
                                    getTitlesWidget: (double value, TitleMeta meta) {
                                      int index = value.toInt();
                                      if (index >= 0 && index < barangayNames.length && index < 10) {
                                        return SideTitleWidget(
                                          meta: meta,
                                          space: 8,
                                          child: Text(
                                            barangayNames[index].length > 6
                                                ? "${barangayNames[index].substring(0, 6)}.."
                                                : barangayNames[index],
                                            style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 30,
                                    interval: 1,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        value.toInt().toString(),
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey[600],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                              ),
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: false,
                                horizontalInterval: 1,
                                getDrawingHorizontalLine: (value) {
                                  return FlLine(
                                    color: Colors.grey[200],
                                    strokeWidth: 1,
                                  );
                                },
                              ),
                              borderData: FlBorderData(
                                show: true,
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.grey[300]!,
                                    width: 1,
                                  ),
                                  left: BorderSide(
                                    color: Colors.grey[300]!,
                                    width: 1,
                                  ),
                                ),
                              ),
                              barTouchData: BarTouchData(
                                enabled: true,
                                touchTooltipData: BarTouchTooltipData(
                                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                                    return BarTooltipItem(
                                      "${barangayNames[groupIndex]}\n",
                                      const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: "${rod.toY.toInt()} incidents",
                                          style: const TextStyle(
                                            color: Colors.amber,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // PIE CHART - DEPARTMENT DISTRIBUTION
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Department Response Distribution",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Incidents handled by each emergency department",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 250,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 4,
                        centerSpaceRadius: 40,
                        sections: [
                          PieChartSectionData(
                            value: deptCounts['PNP']!.toDouble(),
                            title: 'PNP\n${deptCounts['PNP']}',
                            color: Colors.blue[700]!,
                            radius: 80,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            value: deptCounts['BFP']!.toDouble(),
                            title: 'BFP\n${deptCounts['BFP']}',
                            color: Colors.red[700]!,
                            radius: 80,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            value: deptCounts['MDRRMO']!.toDouble(),
                            title: 'MDRRMO\n${deptCounts['MDRRMO']}',
                            color: Colors.green[700]!,
                            radius: 80,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLegendItem("PNP", Colors.blue[700]!),
                      const SizedBox(width: 20),
                      _buildLegendItem("BFP", Colors.red[700]!),
                      const SizedBox(width: 20),
                      _buildLegendItem("MDRRMO", Colors.green[700]!),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // CONCLUSION SECTION
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blueGrey[900]!, Colors.blueGrey[800]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueGrey.withValues(alpha: 0.3),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.analytics, color: Colors.amber, size: 28),
                      SizedBox(width: 12),
                      Text(
                        "Executive Summary",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildConclusionItem(
                    icon: Icons.trending_up,
                    color: Colors.red,
                    title: "Highest Risk Area",
                    description: "$highestBarangay leads with $highestCount incident${highestCount > 1 ? 's' : ''}, requiring immediate attention and resource allocation.",
                  ),
                  const SizedBox(height: 16),
                  _buildConclusionItem(
                    icon: Icons.local_fire_department,
                    color: Colors.orange,
                    title: "Most Active Department",
                    description: "$mostActiveDept handles the majority of cases, indicating their critical role in emergency response.",
                  ),
                  const SizedBox(height: 16),
                  _buildConclusionItem(
                    icon: Icons.location_city,
                    color: Colors.green,
                    title: "Geographic Spread",
                    description: "Incidents span across ${barangayNames.length} barangays, with ${(barangayCounts.length > 3 ? barangayCounts.sublist(0, 3).reduce((a, b) => a + b) : barangayCounts.reduce((a, b) => a + b))} concentrated in the top ${barangayCounts.length > 3 ? 3 : barangayCounts.length} areas.",
                  ),
                  const SizedBox(height: 16),
                  _buildConclusionItem(
                    icon: Icons.warning_amber,
                    color: Colors.amber,
                    title: "Overall Assessment",
                    description: "With $totalIncidents total incident${totalIncidents > 1 ? 's' : ''}, Oas requires sustained emergency preparedness. MDRRMO coordination is essential for effective resource deployment.",
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Recommendation: Increase patrols in high-risk barangays and conduct community disaster preparedness programs.",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                color: color.withValues(alpha: 0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildConclusionItem({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.8),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getBarColor(int index) {
    List<Color> colors = [
      Colors.red[400]!,
      Colors.orange[400]!,
      Colors.amber[400]!,
      Colors.green[400]!,
      Colors.teal[400]!,
      Colors.blue[400]!,
      Colors.indigo[400]!,
      Colors.purple[400]!,
      Colors.pink[400]!,
      Colors.deepOrange[400]!,
    ];
    return colors[index % colors.length];
  }
}