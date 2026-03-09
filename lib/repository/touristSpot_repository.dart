// tourist_spot_repository.dart

import 'package:testes_permissoes/model/touristSpot_model.dart';

class TouristSpotRepository {
  final List<TouristSpot> _spots = [
    TouristSpot(
      id: 'spot_001',
      name: 'Praça dos cristais',
      region: 'Brasília',
      latitude: -15.772847729077249,
      longitude: -47.92120243241048,
      validationRadiusInMeters: 200,
    ),
    TouristSpot(
      id: 'spot_002',
      name: 'Memorial JK',
      region: 'Brasília',
      latitude: -15.78410304192765,
      longitude: -47.913343675993396,
      validationRadiusInMeters: 100,
    ),
    TouristSpot(
      id: 'spot_003',
      name: 'Parque da cidade Sarah Kubitschek',
      region: 'Areal',
      latitude: -15.79051781706345,
      longitude: -47.90040134715763,
      validationRadiusInMeters: 100,
    ),
    TouristSpot(
      id: 'spot_004',
      name: 'Fundação Athos Bulcão',
      region: 'Asa sul',
      latitude: -15.81692647169261,
      longitude:  -47.912222818321275,
      validationRadiusInMeters: 50,
    ),
    TouristSpot(
      id: "spot_005",
      name: "Catedral Nossa Senhora Aparecida",
      region: "Brasília",
      latitude: -15.797882780222906,
      longitude: -47.875890455225914,
      validationRadiusInMeters: 50,
    ),
    TouristSpot(
      id: "spot_006",
      name: "Praça dos três poderes",
      region: "Brasília",
      latitude: -15.800575973752736,
      longitude: -47.861324020171296,
      validationRadiusInMeters: 300,
    ),

  ];

  List<TouristSpot> getAll() => _spots;

  TouristSpot? getById(String id) {
    return _spots.cast<TouristSpot?>().firstWhere(
      (s) => s?.id == id,
      orElse: () => null,
    );
  }

  TouristSpot? getByRegion(String region) {
    return _spots.cast<TouristSpot?>().firstWhere(
      (s) => s?.region == region,
      orElse: () => null,
    );
  }
}
