import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/place_suggestion_model.dart';

/// Service for Google Places Autocomplete & Details API
/// Can be used anywhere in the app for address suggestions
class GooglePlacesService {
  static const String _apiKey = 'AIzaSyABLOfqJ0SJf434VnQmcSItEL3_scUlD70';
  static const String _baseUrl = 'https://maps.googleapis.com/maps/api/place';

  /// Search for place suggestions based on user input
  static Future<List<PlaceSuggestion>> searchPlaces(String query) async {
    if (query.isEmpty) return [];

    final url = Uri.parse(
      '$_baseUrl/autocomplete/json?input=${Uri.encodeComponent(query)}&key=$_apiKey',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final predictions = data['predictions'] as List? ?? [];

        return predictions
            .map((p) => PlaceSuggestion.fromJson(p as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      // Silently fail – return empty list
    }

    return [];
  }

  /// Get place details (lat, lng, formatted address) by placeId
  static Future<PlaceDetails?> getPlaceDetails(String placeId) async {
    final url = Uri.parse(
      '$_baseUrl/details/json?place_id=$placeId&fields=geometry,formatted_address&key=$_apiKey',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final result = data['result'] as Map<String, dynamic>?;

        if (result != null) {
          final geometry = result['geometry'] as Map<String, dynamic>?;
          final location = geometry?['location'] as Map<String, dynamic>?;

          if (location != null) {
            return PlaceDetails(
              latitude: (location['lat'] as num).toDouble(),
              longitude: (location['lng'] as num).toDouble(),
              formattedAddress: result['formatted_address'] as String? ?? '',
            );
          }
        }
      }
    } catch (e) {
      // Silently fail – return null
    }

    return null;
  }
}
