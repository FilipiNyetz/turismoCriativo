import 'package:flutter/material.dart';
import 'package:testes_permissoes/model/achievement_model.dart';
import 'package:testes_permissoes/repository/achievement_repository.dart';

class AchievementViewmodel extends ChangeNotifier {
  final List<Achievement> _achievements =
      List<Achievement>.from(AchievementRepository().getAll());

  List<Achievement> get achievements => List.unmodifiable(_achievements);

  Achievement? getByChallengeId(String challengeId) {
    return _achievements.cast<Achievement?>().firstWhere(
      (a) => a?.challengeId == challengeId,
      orElse: () => null,
    );
  }

  bool isCompleted(String challengeId) {
    return _achievements.any(
      (a) => a.challengeId == challengeId && a.isUnlocked,
    );
  }

  void unlock(String challengeId, String capturedPhotoPath) {
    final index =
        _achievements.indexWhere((a) => a.challengeId == challengeId);
    if (index != -1) {
      _achievements[index] = _achievements[index].unlock(capturedPhotoPath);
      notifyListeners();
    }
  }
}
