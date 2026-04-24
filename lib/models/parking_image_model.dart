class ParkingImageModel {
  factory ParkingImageModel.fromJson(Map<String, dynamic> json) {
    return ParkingImageModel(
      id: json['id'] as int?,
      parkingLocationId: json['parking_location_id'] as int?,
      imagePath: json['image_path'] as String?,
      order: json['order'] as int?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  ParkingImageModel({
    this.id,
    this.parkingLocationId,
    this.imagePath,
    this.order,
    this.createdAt,
    this.updatedAt,
  });
  final int? id;
  final int? parkingLocationId;
  final String? imagePath;
  final int? order;
  final String? createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parking_location_id': parkingLocationId,
      'image_path': imagePath,
      'order': order,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
