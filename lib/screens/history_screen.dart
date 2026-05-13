import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/report_service.dart';
import '../services/auth_service.dart';
import '../models/report.dart';
import '../models/user.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String selectedBarangay = "All";

  final List<String> oasBarangays = [
    'All',
    'Badbad',
    'Badian',
    'Bagsa',
    'Bagumbayan',
    'Balogo',
    'Banao',
    'Bangiawon',
    'Bogtong',
    'Bongoran',
    'Busac',
    'Cadawag',
    'Cagmanaba',
    'Calaguimit',
    'Calpi',
    'Calzada',
    'Camagong',
    'Casinagan',
    'Centro Poblacion',
    'Coliat',
    'Del Rosario',
    'Gumabao',
    'Ilaor Norte',
    'Ilaor Sur',
    'Iraya Norte',
    'Iraya Sur',
    'Manga',
    'Maporong',
    'Maramba',
    'Matambo',
    'Mayag',
    'Mayao',
    'Moroponros',
    'Nagas',
    'Obaliw-Rinas',
    'Pistola',
    'Ramay',
    'Rizal',
    'Saban',
    'San Agustin',
    'San Antonio',
    'San Isidro',
    'San Jose',
    'San Juan',
    'San Miguel',
    'San Pascual',
    'San Ramon',
    'San Vicente',
    'Tablon',
    'Talisay',
    'Talongog',
    'Tapel',
    'Tobgon',
    'Tobog',
  ];

  @override
  Widget build(BuildContext context) {
    final currentUser = AuthService().currentUser;
    final userType = currentUser?.type ?? UserType.mdrrmo;
    final allReports = ReportService().getAllReports();

    // ✅ THE FIX: Explicitly check for MDRRMO first
    List<Report> filteredReports = allReports.where((report) {
      // 1. If user is MDRRMO, they pass the filter immediately (Total Mix)
      if (userType == UserType.mdrrmo) {
        return true;
      }

      // 2. For PNP/BFP, only show if it was assigned to them
      return report.assignedTo?.toLowerCase() == userType.name.toLowerCase();
    }).toList();

    // 3. Apply Barangay Filter (UI Layer)
    if (selectedBarangay != "All") {
      filteredReports = filteredReports
          .where((r) => r.barangay == selectedBarangay)
          .toList();
    }

    // Sort: Newest incident at the top
    filteredReports.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Incident History"),
        backgroundColor: Colors.blueGrey[900],
      ),
      body: Column(
        children: [
          // Barangay Filter UI
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blueGrey[50],
            child: Row(
              children: [
                const Icon(Icons.location_on, color: Colors.red),
                const SizedBox(width: 10),
                const Text(
                  "Filter:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selectedBarangay,
                    items: oasBarangays.map((String b) {
                      return DropdownMenuItem(value: b, child: Text(b));
                    }).toList(),
                    onChanged: (val) => setState(() => selectedBarangay = val!),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: filteredReports.isEmpty
                ? const Center(child: Text("No incident history found."))
                : ListView.builder(
                    itemCount: filteredReports.length,
                    itemBuilder: (context, index) {
                      final report = filteredReports[index];
                      // ✅ FIXED DATE FORMAT: No more j51
                      String formattedTime = DateFormat(
                        'hh:mm a',
                      ).format(report.timestamp);
                      String formattedDate = DateFormat(
                        'MM/dd/yy',
                      ).format(report.timestamp);

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _getDeptColor(report.assignedTo),
                            child: Icon(
                              _getIcon(report.category),
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          title: Text("${report.eventType}"),
                          subtitle: Text(
                            "${report.barangay}\n$formattedDate at $formattedTime",
                          ),
                          isThreeLine: true,
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getDeptColor(
                                report.assignedTo,
                              ).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              report.assignedTo?.toUpperCase() ?? "PENDING",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: _getDeptColor(report.assignedTo),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Color _getDeptColor(String? dept) {
    if (dept == null) return Colors.red; // PENDING/NEW
    switch (dept.toLowerCase()) {
      case 'pnp':
        return Colors.blue;
      case 'bfp':
        return Colors.orange;
      default:
        return Colors.blueGrey;
    }
  }

  IconData _getIcon(String category) {
    if (category == 'BFP') return Icons.local_fire_department;
    if (category == 'PNP') return Icons.shield;
    return Icons.emergency;
  }
}
