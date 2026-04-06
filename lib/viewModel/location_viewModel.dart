import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:testes_permissoes/model/userLocation_model.dart';

class LocationViewModel extends ChangeNotifier {
  double lat = 0.0;
  double long = 0.0;
  String erro = "";
  bool isLoading = false;

  Future<UserLocation> getLocation() async {
    try {
      isLoading = true;
      erro = "";
      notifyListeners();

      Position posicao = await _posicaoAtual();
      lat = posicao.latitude;
      long = posicao.longitude;
      return UserLocation(latitude: posicao.latitude, longitude: posicao.longitude);
      
    } catch (e) {
      erro = e.toString();
      return UserLocation(latitude: 0.0, longitude: 0.0);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<Position> _posicaoAtual() async {
    bool ativado = await Geolocator.isLocationServiceEnabled();
    if (!ativado) return Future.error("Habilite a localização");

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Permissão de localização negada");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error("Permissão negada permanentemente");
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    ).timeout(
      const Duration(seconds: 15),
      onTimeout: () => Future.error('Tempo esgotado ao obter localização. Tente novamente.'),
    );
  }
}
