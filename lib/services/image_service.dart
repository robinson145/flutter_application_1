import 'dart:io';
import 'package:flutter/foundation.dart'; // Required for debugPrint
import 'package:image_picker/image_picker.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        return File(pickedFile.path);
      }
      return null;
    } catch (e) {
      // FIX: Changed print to debugPrint
      debugPrint('Error picking image: $e');
      return null;
    }
  }

  Future<File?> pickFromCamera() => pickImage(ImageSource.camera);
  Future<File?> pickFromGallery() => pickImage(ImageSource.gallery);
}
