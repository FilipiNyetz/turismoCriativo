import 'package:flutter/material.dart';
import 'package:testes_permissoes/model/touristSpot_model.dart';
import 'package:testes_permissoes/repository/touristSpot_repository.dart';

class TouristspotsViewmodel extends ChangeNotifier{
  List<TouristSpot> get touristSpots => TouristSpotRepository().getAll();

  
}