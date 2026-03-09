import 'package:flutter/material.dart';
import 'package:testes_permissoes/model/challenge_model.dart';
import 'package:testes_permissoes/model/touristSpot_model.dart';
import 'package:testes_permissoes/repository/challenge_repository.dart';
import 'package:testes_permissoes/repository/touristSpot_repository.dart';

class ChallengeViewModel extends ChangeNotifier {
  final ChallengeRepository _challengeRepository = ChallengeRepository();
  final TouristSpotRepository _spotRepository = TouristSpotRepository();

  List<Challenge> get challenges => _challengeRepository.getAll();

  TouristSpot? getSpotForChallenge(Challenge challenge) {
    return _spotRepository.getById(challenge.touristSpotId);
  }
}
