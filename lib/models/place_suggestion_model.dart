/// Model for a Google Places autocomplete suggestion
class PlaceSuggestion {
  PlaceSuggestion({required this.description, required this.placeId});

  factory PlaceSuggestion.fromJson(Map<String, dynamic> json) {
    return PlaceSuggestion(
      description: json['description'] as String? ?? '',
      placeId: json['place_id'] as String? ?? '',
    );
  }

  final String description;
  final String placeId;
}

/// Model for place details (lat, lng, formatted address)
class PlaceDetails {
  PlaceDetails({
    required this.latitude,
    required this.longitude,
    required this.formattedAddress,
  });

  final double latitude;
  final double longitude;
  final String formattedAddress;
}
