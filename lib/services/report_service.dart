import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:geolocator/geolocator.dart';
import '../models/report.dart';

class ReportService {
  // Static list with Mock Data for demonstration/defense purposes
  static List<Report> localDb = [
    Report(
      id: "DEMO-001",
      category: "BFP",
      eventType: "Residential Fire",
      barangay: "Bagsa",
      senderName: "Juan Dela Cruz",
      senderPhone: "09123456789",
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      imagePath: "", // Empty for mock
      latitude: 13.2562,
      longitude: 123.4891,
      assignedTo: "bfp",
      adminRemarks: "Proceed with two fire trucks immediately.",
      userComment: "Fire is spreading to the neighboring house!",
    ),
    Report(
      id: "DEMO-002",
      category: "PNP",
      eventType: "Vehicular Accident",
      barangay: "Centro Poblacion",
      senderName: "Maria Clara",
      senderPhone: "09987654321",
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
      imagePath: "",
      latitude: 13.2580,
      longitude: 123.4900,
      assignedTo: "pnp",
      adminRemarks: "Coordinate with local traffic units.",
      userComment: "Two motorcycles collided near the plaza.",
    ),
    Report(
      id: "DEMO-003",
      category: "MDRRMO",
      eventType: "Flood Alert",
      barangay: "Ilaor Sur",
      senderName: "Pedro Penduko",
      senderPhone: "09151234567",
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      imagePath: "",
      latitude: 13.2605,
      longitude: 123.4850,
      assignedTo: null, // This shows as "PENDING"
      userComment: "Water level is rising rapidly due to heavy rain.",
    ),
  ];

  Future<Position> getCurrentLocation() async {
    // ... (keep your existing location logic here)
    return await Geolocator.getCurrentPosition();
  }

  Future<void> submitReport({
    required String category,
    required String eventType,
    required File imageFile,
    required String senderName,
    required String senderPhone,
    required String barangay,
    String? userComment,
    String? audioPath,
    String? videoPath,
  }) async {
    try {
      Position pos = await getCurrentLocation();
      final directory = await getApplicationDocumentsDirectory();
      final String fileName =
          'IMG_${DateTime.now().millisecondsSinceEpoch}.png';
      final File localImage = await imageFile.copy(
        '${directory.path}/$fileName',
      );

      Report newReport = Report(
        id: "ID-${DateTime.now().millisecondsSinceEpoch}",
        category: category,
        eventType: eventType,
        imagePath: localImage.path,
        latitude: pos.latitude,
        longitude: pos.longitude,
        timestamp: DateTime.now(),
        senderName: senderName,
        senderPhone: senderPhone,
        barangay: barangay,
        userComment: userComment,
        audioPath: audioPath,
        videoPath: videoPath,
        assignedTo: null,
        adminRemarks: null,
      );

      localDb.add(newReport);
    } catch (e) {
      rethrow;
    }
  }

  List<Report> getAllReports() => localDb;
}
