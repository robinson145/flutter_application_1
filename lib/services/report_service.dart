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
      imagePath: "",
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
      assignedTo: null,
      userComment: "Water level is rising rapidly due to heavy rain.",
    ),
  ];

  Future<Position?> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return null; // GPS disabled, return null instead of crashing
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null; // User denied, return null
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null; // Permanently denied, return null
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null; // Any error, return null
    }
  }

  Future<void> submitReport({
    required String category,
    required String eventType,
    required File imageFile,
    required String senderName,
    required String senderPhone,
    required String barangay,
    double? latitude,
    double? longitude,
    String? userComment,
    String? audioPath,
    String? videoPath,
  }) async {
    try {
      // Use provided coordinates OR try to get current location
      double reportLat = latitude ?? 0.0;
      double reportLng = longitude ?? 0.0;

      // Only try GPS if no coordinates were passed
      if (latitude == null || longitude == null) {
        final Position? pos = await getCurrentLocation();
        if (pos != null) {
          reportLat = pos.latitude;
          reportLng = pos.longitude;
        }
      }

      final directory = await getApplicationDocumentsDirectory();
      final String fileName = 'IMG_${DateTime.now().millisecondsSinceEpoch}.png';
      final File localImage = await imageFile.copy(
        '${directory.path}/$fileName',
      );

      Report newReport = Report(
        id: "ID-${DateTime.now().millisecondsSinceEpoch}",
        category: category,
        eventType: eventType,
        imagePath: localImage.path,
        latitude: reportLat,
        longitude: reportLng,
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