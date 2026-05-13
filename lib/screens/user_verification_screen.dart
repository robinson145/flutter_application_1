import 'dart:io';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/image_service.dart';
import '../widgets/custom_button.dart';
import 'report_screen.dart';

class UserVerificationScreen extends StatefulWidget {
  const UserVerificationScreen({super.key});

  @override
  State<UserVerificationScreen> createState() => _UserVerificationScreenState();
}

class _UserVerificationScreenState extends State<UserVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  final _authService = AuthService();
  final _imageService = ImageService();

  bool _isLoading = false;
  File? _profileImage;
  File? _idImage;

  Future<void> _handleImagePicking(bool isProfile) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(isProfile ? 'Take Photo' : 'Take Photo of ID'),
              onTap: () async {
                Navigator.pop(context);
                final image = await _imageService.pickFromCamera();
                if (!mounted || image == null) return;
                setState(
                  () => isProfile ? _profileImage = image : _idImage = image,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () async {
                Navigator.pop(context);
                final image = await _imageService.pickFromGallery();
                if (!mounted || image == null) return;
                setState(
                  () => isProfile ? _profileImage = image : _idImage = image,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitVerification() async {
    if (!_formKey.currentState!.validate()) return;

    if (_profileImage == null || _idImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _profileImage == null
                ? 'Please add a profile picture'
                : 'Please upload a valid ID',
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final currentUser = _authService.currentUser!;

      // Note: Ensure your User model has middleName defined
      final updatedUser = currentUser.copyWith(
        firstName: _firstNameController.text.trim(),
        middleName: _middleNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        isVerified: true,
      );

      await _authService.updateUserProfile(updatedUser);

      if (!mounted) return;

      setState(() => _isLoading = false);

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const ReportScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Verification failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Verification'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Complete your profile to send emergency reports',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 65,
                      // FIX: Replaced .withOpacity with .withValues per image_e10ef5.png
                      backgroundColor: Colors.red.withValues(alpha: 0.1),
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!)
                          : null,
                      child: _profileImage == null
                          ? const Icon(
                              Icons.person,
                              size: 70,
                              color: Colors.red,
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: FloatingActionButton.small(
                        backgroundColor: Colors.red,
                        onPressed: () => _handleImagePicking(true),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  _profileImage != null
                      ? 'Photo Attached'
                      : 'Add Profile Photo',
                  style: TextStyle(
                    color: _profileImage != null ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              _buildTextField(
                _firstNameController,
                'First Name *',
                Icons.person_outline,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                _middleNameController,
                'Middle Name',
                Icons.person_outline,
                required: false,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                _lastNameController,
                'Last Name *',
                Icons.person_outline,
              ),
              const SizedBox(height: 16),

              TextFormField(
                enabled: false,
                // FIX: Use initialValue instead of value per image_e10ef5.png
                initialValue: _authService.currentUser?.phoneNumber ?? '',
                decoration: InputDecoration(
                  labelText: 'Registered Contact Number',
                  prefixIcon: const Icon(Icons.phone),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Identity Verification',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => _handleImagePicking(false),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _idImage != null
                          ? Colors.green
                          : Colors.grey.shade400,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    // FIX: Replaced .withOpacity with .withValues
                    color: _idImage != null
                        ? Colors.green.withValues(alpha: 0.05)
                        : Colors.grey.withValues(alpha: 0.05),
                  ),
                  child: Column(
                    children: [
                      if (_idImage != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            _idImage!,
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        )
                      else ...[
                        const Icon(
                          Icons.badge_outlined,
                          size: 48,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Upload a photo of your Valid ID',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),

              CustomButton(
                text: 'Complete Verification',
                onPressed: _submitVerification,
                isLoading: _isLoading,
                color: Colors.red,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      validator: (value) => (required && (value == null || value.isEmpty))
          ? 'Field is required'
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
