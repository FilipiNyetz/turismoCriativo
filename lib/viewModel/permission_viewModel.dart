import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

class PermissionViewModel extends ChangeNotifier {
  bool locationGranted = false;
  bool cameraGranted = false;
  bool locationPermanentlyDenied = false;
  bool cameraPermanentlyDenied = false;
  bool isLoading = false;

  bool get allGranted => locationGranted && cameraGranted;
  bool get anyPermanentlyDenied =>
      locationPermanentlyDenied || cameraPermanentlyDenied;

  Future<void> checkPermissions() async {
    final location = await ph.Permission.locationWhenInUse.status;
    final camera = await ph.Permission.camera.status;

    locationGranted = location.isGranted;
    cameraGranted = camera.isGranted;
    locationPermanentlyDenied = location.isPermanentlyDenied;
    cameraPermanentlyDenied = camera.isPermanentlyDenied;

    notifyListeners();
  }

  Future<void> requestPermissions() async {
    isLoading = true;
    notifyListeners();

    final statuses = await [
      ph.Permission.locationWhenInUse,
      ph.Permission.camera,
    ].request();

    final locationStatus = statuses[ph.Permission.locationWhenInUse]!;
    final cameraStatus = statuses[ph.Permission.camera]!;

    locationGranted = locationStatus.isGranted;
    cameraGranted = cameraStatus.isGranted;
    locationPermanentlyDenied = locationStatus.isPermanentlyDenied;
    cameraPermanentlyDenied = cameraStatus.isPermanentlyDenied;

    isLoading = false;
    notifyListeners();
  }

  Future<void> openSettings() async {
    await ph.openAppSettings();
  }
}
