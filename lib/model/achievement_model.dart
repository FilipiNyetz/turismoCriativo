class Achievement {
  final String id;
  final String challengeId;
  final String fullImagePath;
  final String historicalDescription;
  final String funFact;

  // Preenchidos apenas ao desbloquear
  final bool isUnlocked;
  final String? capturedPhotoPath;
  final DateTime? achievedAt;

  const Achievement({
    required this.id,
    required this.challengeId,
    required this.fullImagePath,
    required this.historicalDescription,
    required this.funFact,
    this.isUnlocked = false,
    this.capturedPhotoPath,
    this.achievedAt,
  });

  Achievement unlock(String capturedPhotoPath) {
    return Achievement(
      id: id,
      challengeId: challengeId,
      fullImagePath: fullImagePath,
      historicalDescription: historicalDescription,
      funFact: funFact,
      isUnlocked: true,
      capturedPhotoPath: capturedPhotoPath,
      achievedAt: DateTime.now(),
    );
  }
}
