class SpaceModel {
  SpaceModel({
    this.id,
    this.parkingLocationId,
    this.spaceNumber = '',
    this.status = '',
    this.isActive = true,
    this.notes,
  });

  factory SpaceModel.fromJson(Map<String, dynamic> json) {
    return SpaceModel(
      id: json['id'] as int?,
      parkingLocationId: json['parking_location_id'] as int?,
      spaceNumber: json['space_number']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      isActive: json['is_active'] as bool? ?? true,
      notes: json['notes'] as String?,
    );
  }

  final int? id;
  final int? parkingLocationId;
  final String spaceNumber;
  final String status;
  final bool isActive;
  final String? notes;

  bool get isAvailable => status == 'available';

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parking_location_id': parkingLocationId,
      'space_number': spaceNumber,
      'status': status,
      'is_active': isActive,
      'notes': notes,
    };
  }
}
