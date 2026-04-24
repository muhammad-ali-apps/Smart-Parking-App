/// Parking type model
class ParkingType {
  ParkingType({
    this.id,
    this.name,
    this.slug,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  /// Create from JSON
  factory ParkingType.fromJson(Map<String, dynamic> json) {
    return ParkingType(
      id: json['id'] as int?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      status: json['status'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }
  final int? id;
  final String? name;
  final String? slug;
  final bool? status;
  final String? createdAt;
  final String? updatedAt;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
