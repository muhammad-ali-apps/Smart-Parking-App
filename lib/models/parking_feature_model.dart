/// Parking feature model
class ParkingFeature {
  ParkingFeature({this.id, this.name});

  /// Create from JSON
  factory ParkingFeature.fromJson(Map<String, dynamic> json) {
    return ParkingFeature(
      id: json['id'] as int?,
      name: json['name'] as String?,
    );
  }
  final int? id;
  final String? name;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
