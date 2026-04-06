import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CameraViewModel extends ChangeNotifier {
  final _imagePicker = ImagePicker();
  File? imageFile;
  bool isLoading = false;

  Future<void> takePhoto() async {
    try {
      imageFile = null;
      isLoading = true;
      notifyListeners();

      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        imageFile = File(pickedFile.path);
      }
    } catch (e) {
      imageFile = null;
    } finally {
      isLoading = false;
      notifyListeners(); // sempre notifica, com foto ou sem
    }
  }

  void clearPhoto() {
    imageFile = null;
    notifyListeners();
  }
}
