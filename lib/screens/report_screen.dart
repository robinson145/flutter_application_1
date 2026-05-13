import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../services/report_service.dart';
import '../models/user.dart';
import 'admin_dashboard.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final ReportService _reportService = ReportService();

  // Profile data
  final String userName = "Robinson Mateo Quinday";
  final String userPhone = "09123456789";

  String? selectedCategory;
  String? selectedEvent;
  String? selectedBarangay;
  File? _image;
  bool _isSubmitting = false;

  final List<String> categories = ['PNP', 'BFP', 'MDRRMO'];

  final Map<String, List<String>> eventCategories = {
    'PNP': [
      'Theft/Stealing',
      'Shooting Incident',
      'Physical Altercation/Mauling',
      'Robbery',
      'Suspicious Activity',
      'Drug Related Incidents',
    ],
    'BFP': [
      'Residential Fire',
      'Commercial/Industrial Fire',
      'Forest/Grass Fire',
      'Gas Leak/Explosion',
      'Electrical Fire',
    ],
    'MDRRMO': [
      'Flooding',
      'Landslide/Soil Erosion',
      'Earthquake Damage',
      'Vehicular Accident',
      'Medical Emergency/First Aid',
      'Animal Rescue/Removal',
    ],
  };

  final List<String> oasBarangays = [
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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showTermsDialog());
  }

  void _showTermsDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red),
              SizedBox(width: 10),
              Text("Legal Disclaimer"),
            ],
          ),
          content: const Text(
            "By using this app, you agree that all information provided is true and accurate. \n\n"
            "Making FALSE REPORTS is a criminal offense under Philippine Law. "
            "Proceed only if this is a real emergency.",
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
              child: const Text("CANCEL"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                "I AGREE",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  void _sendReport() async {
    if (selectedCategory == null ||
        selectedEvent == null ||
        selectedBarangay == null ||
        _image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all selections and take a photo"),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await _reportService.submitReport(
        category: selectedCategory!,
        eventType: selectedEvent!,
        imageFile: _image!,
        senderName: userName,
        senderPhone: userPhone,
        barangay: selectedBarangay!,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Emergency Report Sent Successfully!")),
        );
        setState(() {
          selectedCategory = null;
          selectedEvent = null;
          selectedBarangay = null;
          _image = null;
          _isSubmitting = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  // ✅ HELPER METHOD FOR SIDEBAR TILES
  Widget _buildFirstAidTile({
    required IconData icon,
    required String title,
    required String instructions,
  }) {
    return ExpansionTile(
      leading: CircleAvatar(
        backgroundColor: Colors.red.withOpacity(0.1),
        child: Icon(icon, color: Colors.red, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(72, 0, 20, 16),
          child: Text(
            instructions,
            style: TextStyle(
              color: Colors.grey[800],
              height: 1.5,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("OAS Emergency"),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const AdminDashboard(userType: UserType.mdrrmo),
              ),
            ),
          ),
        ],
      ),
      // ✅ SIDEBAR (DRAWER) ADDED FOR USERS
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.red),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.health_and_safety, color: Colors.white, size: 50),
                  SizedBox(height: 10),
                  Text(
                    "First Aid Guide",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "EMERGENCY INSTRUCTIONS",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            _buildFirstAidTile(
              icon: Icons.personal_injury,
              title: "Severe Bleeding",
              instructions:
                  "1. Apply firm, direct pressure with a clean cloth.\n2. Do not remove the cloth if soaked; add another on top.\n3. Elevate the wound above the heart.",
            ),
            _buildFirstAidTile(
              icon: Icons.air,
              title: "Choking",
              instructions:
                  "1. Stand behind the person and wrap arms around the waist.\n2. Make a fist above the navel.\n3. Perform quick, upward thrusts.",
            ),
            _buildFirstAidTile(
              icon: Icons.local_fire_department,
              title: "Burns",
              instructions:
                  "1. Run cool water over the burn for 10-20 minutes.\n2. Remove jewelry before swelling.\n3. Cover loosely with a sterile bandage.",
            ),
            _buildFirstAidTile(
              icon: Icons.flash_on,
              title: "Seizures",
              instructions:
                  "1. Place the person on their side.\n2. Clear sharp objects away.\n3. Protect the head.\n4. DO NOT put anything in the mouth.",
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About Oas Emergency"),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: _isSubmitting
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: ListView(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Reporting as: $userName",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 1. BARANGAY SELECTION
                  DropdownButtonFormField<String>(
                    value: selectedBarangay,
                    hint: const Text("Select your Barangay"),
                    items: oasBarangays
                        .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedBarangay = val),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Current Location",
                    ),
                  ),
                  const SizedBox(height: 15),

                  // 2. DEPARTMENT SELECTION
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    hint: const Text("Select Department"),
                    items: categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedCategory = val;
                        selectedEvent = null;
                      });
                    },
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Concerned Department",
                    ),
                  ),
                  const SizedBox(height: 15),

                  // 3. DYNAMIC EVENT TYPE SELECTION
                  DropdownButtonFormField<String>(
                    value: selectedEvent,
                    hint: const Text("Select Event Type"),
                    items: selectedCategory == null
                        ? []
                        : eventCategories[selectedCategory]!
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                    onChanged: (val) => setState(() => selectedEvent = val),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Type of Emergency",
                    ),
                    disabledHint: const Text("Choose Department first"),
                  ),
                  const SizedBox(height: 20),

                  // IMAGE PREVIEW AREA
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _image == null
                        ? const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt,
                                size: 50,
                                color: Colors.grey,
                              ),
                              Text(
                                "Take/Attach Evidence Photo",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(_image!, fit: BoxFit.cover),
                          ),
                  ),
                  const SizedBox(height: 15),

                  // CAMERA & GALLERY BUTTONS
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _pickImage(ImageSource.camera),
                          icon: const Icon(Icons.camera),
                          label: const Text("Camera"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _pickImage(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library),
                          label: const Text("Gallery"),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // SUBMIT BUTTON
                  SizedBox(
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _sendReport,
                      child: const Text(
                        "SEND EMERGENCY REPORT",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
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
