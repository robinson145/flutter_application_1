class Report {
  final String id;
  final String category;
  final String eventType;
  final String barangay;
  final String senderName;
  final String senderPhone;
  final DateTime timestamp;
  final String imagePath; // The file path for the photo
  final String? audioPath; // ✅ New
  final String? videoPath; // ✅ New
  final String? userComment; // ✅ New
  String? assignedTo;
  String? adminRemarks;
  final double latitude;
  final double longitude;

  Report({
    required this.id,
    required this.category,
    required this.eventType,
    required this.barangay,
    required this.senderName,
    required this.senderPhone,
    required this.timestamp,
    required this.imagePath,
    this.audioPath,
    this.videoPath,
    this.userComment,
    this.assignedTo,
    this.adminRemarks,
    required this.latitude,
    required this.longitude,
  });
}
