class TouristSpot {
  final String id;
  final String name;
  final String region;
  final double latitude;
  final double longitude;
  final double validationRadiusInMeters;

  const TouristSpot({
    required this.id,
    required this.name,
    required this.region,
    required this.latitude,
    required this.longitude,
    required this.validationRadiusInMeters,
  });
}

