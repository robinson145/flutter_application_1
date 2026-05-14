import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';
import '../services/report_service.dart';
import '../services/auth_service.dart';
import '../models/report.dart';
import '../models/user.dart';
import 'history_screen.dart';
import 'analytics_screen.dart';

class AdminDashboard extends StatefulWidget {
  final UserType? userType;
  const AdminDashboard({super.key, this.userType});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final TextEditingController _remarksController = TextEditingController();

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  void _handleLogout() {
    AuthService().logout();
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final currentType =
        widget.userType ?? AuthService().currentUser?.type ?? UserType.mdrrmo;
    final allReports = ReportService().getAllReports();

    final reports = currentType == UserType.mdrrmo
        ? allReports
        : allReports
              .where(
                (r) =>
                    r.assignedTo?.toLowerCase() ==
                    currentType.name.toLowerCase(),
              )
              .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Oas ${currentType.name.toUpperCase()} Dashboard"),
        backgroundColor: currentType == UserType.mdrrmo
            ? Colors.red
            : Colors.blueGrey,
        actions: [
          if (currentType == UserType.mdrrmo)
            IconButton(
              icon: const Icon(Icons.bar_chart),
              tooltip: "View Analytics",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AnalyticsScreen(),
                  ),
                );
              },
            ),
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: "View History",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistoryScreen()),
              );
            },
          ),
          IconButton(icon: const Icon(Icons.logout), onPressed: _handleLogout),
        ],
      ),
      body: reports.isEmpty
          ? const Center(
              child: Text(
                "No Reports Assigned to You Yet.",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
          : Column(
              children: [
                if (currentType == UserType.mdrrmo)
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AnalyticsScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[900],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.analytics, color: Colors.amber),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "System Insights",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Monitoring ${allReports.length} total incidents in Oas",
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                Expanded(
                  child: ListView.builder(
                    itemCount: reports.length,
                    itemBuilder: (context, index) {
                      final report = reports[index];
                      String formattedDate = DateFormat(
                        'jm',
                      ).format(report.timestamp);

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        elevation: 2,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.red[50],
                            child: const Icon(Icons.warning, color: Colors.red),
                          ),
                          title: Text(
                            "${report.category} - ${report.eventType}",
                          ),
                          subtitle: Text("${report.barangay} • $formattedDate"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (report.videoPath != null)
                                const Icon(Icons.videocam, color: Colors.blue, size: 18),
                              if (report.audioPath != null)
                                const Padding(
                                  padding: EdgeInsets.only(left: 4),
                                  child: Icon(Icons.mic, color: Colors.orange, size: 18),
                                ),
                              if (report.userComment != null && report.userComment!.isNotEmpty)
                                const Padding(
                                  padding: EdgeInsets.only(left: 4),
                                  child: Icon(Icons.comment, color: Colors.green, size: 18),
                                ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                              ),
                            ],
                          ),
                          onTap: () =>
                              _showReportDetails(context, report, currentType),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  void _showReportDetails(
    BuildContext context,
    Report report,
    UserType currentType,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              "Incident Details (${report.id})",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),

            // MULTIMEDIA INDICATORS
            Wrap(
              spacing: 8,
              children: [
                if (report.imagePath.isNotEmpty)
                  Chip(
                    avatar: const Icon(Icons.image, size: 16),
                    label: const Text("Photo"),
                    backgroundColor: Colors.red[50],
                  ),
                if (report.videoPath != null)
                  const Chip(
                    avatar: Icon(Icons.videocam, size: 16, color: Colors.blue),
                    label: Text("Video"),
                    backgroundColor: Color(0xFFE3F2FD),
                  ),
                if (report.audioPath != null)
                  const Chip(
                    avatar: Icon(Icons.mic, size: 16, color: Colors.orange),
                    label: Text("Audio"),
                    backgroundColor: Color(0xFFFFF3E0),
                  ),
                if (report.userComment != null && report.userComment!.isNotEmpty)
                  const Chip(
                    avatar: Icon(Icons.comment, size: 16, color: Colors.green),
                    label: Text("Text"),
                    backgroundColor: Color(0xFFE8F5E9),
                  ),
              ],
            ),
            const SizedBox(height: 15),

            // EVIDENCE PHOTO
            const Text(
              "Evidence Photo:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(report.imagePath),
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 150,
                  color: Colors.grey[200],
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.broken_image, color: Colors.grey, size: 40),
                      Text(
                        "Image file not found on this device",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // VIDEO PLAYER PLACEHOLDER
            if (report.videoPath != null) ...[
              const Text(
                "Video Evidence:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.play_circle_fill, color: Colors.white, size: 60),
                      const SizedBox(height: 8),
                      Text(
                        "Video: ${report.videoPath!.split('/').last}",
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () => _openFile(report.videoPath!),
                        icon: const Icon(Icons.open_in_new),
                        label: const Text("Open Video"),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],

            // AUDIO PLAYER PLACEHOLDER
            if (report.audioPath != null) ...[
              const Text(
                "Audio Evidence:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.mic, color: Colors.orange, size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Audio: ${report.audioPath!.split('/').last}",
                            style: const TextStyle(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          const LinearProgressIndicator(
                            value: 0,
                            backgroundColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.play_arrow, color: Colors.orange),
                      onPressed: () => _openFile(report.audioPath!),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
            ],

            // TEXT COMMENT
            if (report.userComment != null && report.userComment!.isNotEmpty) ...[
              const Text(
                "Text Description:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Text(
                  report.userComment!,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],

            // GPS COORDINATES
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on, color: Colors.blue.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "GPS Coordinates",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        Text(
                          "Lat: ${report.latitude.toStringAsFixed(6)}, Lng: ${report.longitude.toStringAsFixed(6)}",
                          style: TextStyle(fontSize: 12, color: Colors.blue.shade800),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _openMap(report.latitude, report.longitude),
                    icon: const Icon(Icons.map, size: 16),
                    label: const Text("Map"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            const Divider(),

            _detailRow("Reporter", report.senderName),
            _detailRow("Contact", report.senderPhone),
            _detailRow("Barangay", report.barangay),
            _detailRow(
              "Received",
              DateFormat('MMMM dd, yyyy - jm').format(report.timestamp),
            ),

            if (report.adminRemarks != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange),
                ),
                child: Text(
                  "MDRRMO INSTRUCTION: ${report.adminRemarks}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
              ),
            ],

            if (currentType == UserType.mdrrmo) ...[
              const SizedBox(height: 20),
              TextField(
                controller: _remarksController,
                decoration: const InputDecoration(
                  labelText: "Add instruction for Department",
                  hintText: "e.g. Please respond to Brgy. Oas immediately",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _disseminateButton("PNP", Colors.blue, report),
                  const SizedBox(width: 10),
                  _disseminateButton("BFP", Colors.orange, report),
                ],
              ),
            ],

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openMap(report.latitude, report.longitude),
                icon: const Icon(Icons.map),
                label: const Text("VIEW ON MAP"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text("$label: $value", style: const TextStyle(fontSize: 14)),
    );
  }

  Widget _disseminateButton(String dept, Color color, Report report) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: color),
        onPressed: () {
          setState(() {
            report.assignedTo = dept.toLowerCase();
            report.adminRemarks = _remarksController.text.isEmpty
                ? "No specific instructions."
                : _remarksController.text;
          });
          _remarksController.clear();
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Report successfully disseminated to $dept"),
            ),
          );
        },
        child: Text(
          "SEND TO $dept",
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Future<void> _openMap(double lat, double lng) async {
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$lat,$lng",
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch map');
    }
  }

  Future<void> _openFile(String filePath) async {
    // Placeholder for opening video/audio files
    // You can integrate video_player or audioplayers package here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Opening: ${filePath.split('/').last}")),
    );
  }
}