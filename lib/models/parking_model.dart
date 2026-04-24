/// Parking location model
class ParkingModel {
  ParkingModel({
    this.id,
    this.name,
    this.address,
    this.latitude,
    this.longitude,
    this.pricePerHour,
    this.availableSpots,
    this.totalSpots,
    this.isOpen,
    this.image,
    this.rating,
    this.openTime,
    this.closeTime,
  });

  /// Create from JSON
  factory ParkingModel.fromJson(Map<String, dynamic> json) {
    return ParkingModel(
      id: json['id']?.toString(),
      name: json['name'] as String?,
      address: json['address'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      pricePerHour: (json['price_per_hour'] as num?)?.toDouble(),
      availableSpots: json['available_spots'] as int?,
      totalSpots: json['total_spots'] as int?,
      image: json['image'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      isOpen: json['is_open'] as bool?,
      openTime: json['open_time'] as String?,
      closeTime: json['close_time'] as String?,
    );
  }
  final String? id;
  final String? name;
  final String? address;
  final double? latitude;
  final double? longitude;
  final double? pricePerHour;
  final int? availableSpots;
  final int? totalSpots;
  final String? image;
  final double? rating;
  final bool? isOpen;
  final String? openTime;
  final String? closeTime;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'price_per_hour': pricePerHour,
      'available_spots': availableSpots,
      'total_spots': totalSpots,
      'image': image,
      'rating': rating,
      'is_open': isOpen,
      'open_time': openTime,
      'close_time': closeTime,
    };
  }

  /// Check if parking is full
  bool get isFull => (availableSpots ?? 0) <= 0;

  /// Get availability percentage
  double get availabilityPercentage {
    if (totalSpots == null || totalSpots == 0) return 0;
    return ((availableSpots ?? 0) / totalSpots!) * 100;
  }
}
