import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:testes_permissoes/model/challenge_model.dart';
import 'package:testes_permissoes/model/touristSpot_model.dart';
import 'package:testes_permissoes/model/userLocation_model.dart';
import 'package:testes_permissoes/repository/touristSpot_repository.dart';
import 'package:testes_permissoes/viewModel/achievement_viewModel.dart';
import 'package:testes_permissoes/viewModel/camera_viewModel.dart';
import 'package:testes_permissoes/viewModel/location_viewModel.dart';

class ValidationViewModel extends ChangeNotifier {
  final TouristSpotRepository _spotRepository = TouristSpotRepository();

  ValidationStatus status = ValidationStatus.idle;
  String locationErrorMessage = '';

  Future<void> validate(
    Challenge challenge,
    CameraViewModel cameraVM,
    LocationViewModel locationVM,
    AchievementViewmodel achievementVM,
  ) async {
    final spot = _spotRepository.getById(challenge.touristSpotId);
    if (spot == null) return;

    status = ValidationStatus.loading;
    locationErrorMessage = '';
    notifyListeners();

    try {
      await cameraVM.takePhoto();

      if (cameraVM.imageFile == null) {
        status = ValidationStatus.idle;
        notifyListeners();
        return;
      }

      await locationVM.getLocation();

      if (locationVM.erro.isNotEmpty) {
        locationErrorMessage = locationVM.erro;
        status = ValidationStatus.locationError;
        notifyListeners();
        return;
      }

      final location = UserLocation(latitude: locationVM.lat, longitude: locationVM.long);
      final isNearby = _isWithinRadius(location, spot);

      if (isNearby) {
        achievementVM.unlock(challenge.id, cameraVM.imageFile!.path);
        status = ValidationStatus.success;
      } else {
        status = ValidationStatus.failed;
      }
    } catch (_) {
      status = ValidationStatus.failed;
    }

    notifyListeners();
  }

  void resetStatus() {
    status = ValidationStatus.idle;
    locationErrorMessage = '';
    notifyListeners();
  }

  bool _isWithinRadius(UserLocation location, TouristSpot spot) {
    final distanceInMeters = Geolocator.distanceBetween(
      location.latitude,
      location.longitude,
      spot.latitude,
      spot.longitude,
    );
    return distanceInMeters <= spot.validationRadiusInMeters;
  }
}

enum ValidationStatus { idle, loading, success, failed, locationError }
