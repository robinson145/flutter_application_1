import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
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
  File? _video;
  File? _audio;
  bool _isSubmitting = false;

  // Text comment controller
  final TextEditingController _commentController = TextEditingController();

  // Location
  double? _latitude;
  double? _longitude;
  bool _locationError = false;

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
    'Badbad', 'Badian', 'Bagsa', 'Bagumbayan', 'Balogo', 'Banao', 'Bangiawon',
    'Bogtong', 'Bongoran', 'Busac', 'Cadawag', 'Cagmanaba', 'Calaguimit',
    'Calpi', 'Calzada', 'Camagong', 'Casinagan', 'Centro Poblacion', 'Coliat',
    'Del Rosario', 'Gumabao', 'Ilaor Norte', 'Ilaor Sur', 'Iraya Norte',
    'Iraya Sur', 'Manga', 'Maporong', 'Maramba', 'Matambo', 'Mayag', 'Mayao',
    'Moroponros', 'Nagas', 'Obaliw-Rinas', 'Pistola', 'Ramay', 'Rizal',
    'Saban', 'San Agustin', 'San Antonio', 'San Isidro', 'San Jose',
    'San Juan', 'San Miguel', 'San Pascual', 'San Ramon', 'San Vicente',
    'Tablon', 'Talisay', 'Talongog', 'Tapel', 'Tobgon', 'Tobog',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showTermsDialog();
      _getCurrentLocation();
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _locationError = true);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _locationError = true);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _locationError = true);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _locationError = false;
      });
    } catch (e) {
      setState(() => _locationError = true);
    }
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

  Future<void> _pickVideo(ImageSource source) async {
    final pickedFile = await ImagePicker().pickVideo(source: source);
    if (pickedFile != null) {
      setState(() => _video = File(pickedFile.path));
    }
  }

  Future<void> _pickAudio() async {
    // Note: For audio, you would typically use file_picker or record package
    // This is a placeholder using file_picker logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Audio recording coming soon. Use text comment for now.'),
      ),
    );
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
        latitude: _latitude,
        longitude: _longitude,
        userComment: _commentController.text.trim().isNotEmpty
            ? _commentController.text.trim()
            : null,
        audioPath: _audio?.path,
        videoPath: _video?.path,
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
          _video = null;
          _audio = null;
          _commentController.clear();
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

            // ✅ HEAT INDEX BUTTON ADDED HERE
            ListTile(
              leading: const Icon(Icons.thermostat, color: Colors.deepOrange),
              title: const Text(
                "Heat Index Monitor",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                "Check Oas weather & heat levels",
                style: TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pop(context); // Close drawer first
                Navigator.pushNamed(context, '/heat_index');
              },
            ),
              ListTile(
  leading: const Icon(Icons.menu_book, color: Colors.green),
  title: const Text(
    "Emergency Guide",
    style: TextStyle(fontWeight: FontWeight.w600),
  ),
  subtitle: const Text(
    "First aid & disaster preparedness",
    style: TextStyle(fontSize: 12),
  ),
  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
  onTap: () {
    Navigator.pop(context);
    Navigator.pushNamed(context, '/emergency_tips');
  },
),
            ListTile(
              leading: const Icon(Icons.menu_book, color: Colors.green),
              title: const Text(
                "Emergency Guide",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                "First aid & disaster preparedness",
                style: TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/emergency_tips');
              },
            ),

            // ✅ EVACUATION CENTERS BUTTON
            ListTile(
              leading: const Icon(Icons.location_city, color: Colors.blue),
              title: const Text(
                "Evacuation Centers",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                "Find shelters in Oas, Albay",
                style: TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/evacuation_centers');
              },
            ),

            const Divider(),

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

                  // BARANGAY SELECTION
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

                  // DEPARTMENT SELECTION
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

                  // EVENT TYPE SELECTION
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

                  // MULTIMEDIA SECTION
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "MULTIMEDIA EVIDENCE",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // PHOTO SECTION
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
                        const SizedBox(height: 10),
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
                        const SizedBox(height: 16),

                        // VIDEO SECTION
                        if (_video != null)
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.videocam, color: Colors.blue),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    "Video: ${_video!.path.split('/').last}",
                                    style: const TextStyle(fontSize: 12),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.red),
                                  onPressed: () => setState(() => _video = null),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _pickVideo(ImageSource.camera),
                                icon: const Icon(Icons.videocam),
                                label: const Text("Record Video"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue[700],
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _pickVideo(ImageSource.gallery),
                                icon: const Icon(Icons.video_library),
                                label: const Text("Pick Video"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue[700],
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // AUDIO SECTION
                        if (_audio != null)
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.orange[50],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.mic, color: Colors.orange),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    "Audio: ${_audio!.path.split('/').last}",
                                    style: const TextStyle(fontSize: 12),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.red),
                                  onPressed: () => setState(() => _audio = null),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: _pickAudio,
                          icon: const Icon(Icons.mic),
                          label: const Text("Record Audio"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[700],
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 44),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // TEXT COMMENT SECTION
                        TextField(
                          controller: _commentController,
                          maxLines: 3,
                          maxLength: 500,
                          decoration: const InputDecoration(
                            hintText: "Describe the emergency situation (optional)",
                            labelText: "Text Description",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.comment),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // LOCATION STATUS
                  if (_locationError)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.orange),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.location_off, color: Colors.orange),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "GPS location unavailable. Report will use barangay location only.",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (_latitude != null && _longitude != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.green),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "GPS captured: ${_latitude!.toStringAsFixed(4)}, ${_longitude!.toStringAsFixed(4)}",
                              style: TextStyle(fontSize: 12, color: Colors.green[800]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 20),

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