import 'parking_image_model.dart';
import 'schedule_model.dart';
import 'space_model.dart';

/// Model for parking location from GET /api/get-parking-locations
class ParkingLocationModel {
  /// Create from cached JSON (flat structure)
  factory ParkingLocationModel.fromCacheJson(Map<String, dynamic> json) {
    return ParkingLocationModel(
      id: json['id'] as int?,
      locationName: json['location_name'] as String?,
      address: json['address'] as String?,
      description: json['description'] as String?,
      pricePerHour: json['price_per_hour'] as String?,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      status: json['status'] as bool?,
      qrImage: json['qr_image'] as String?,
      scheduleType: json['schedule_type'] as String?,
      imageUrl: json['image_url'] as String?,
      locationTypeName: json['location_type_name'] as String?,
      totalSpaces: json['total_spaces'] as int?,
      availableSpaces: json['available_spaces'] as int?,
      completedBookingsCount: json['completed_bookings_count'] as int?,
      locationTypeId: json['location_type_id'] as int?,
      featureIds:
          (json['feature_ids'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
      createdAt: json['created_at'] as String?,
      imageUrls:
          (json['image_urls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      featureNames:
          (json['feature_names'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      schedules:
          (json['schedules'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ScheduleModel.fromJson(Map<String, dynamic>.from(e as Map)),
              )
              .toList() ??
          [],
      spaces:
          (json['spaces'] as List<dynamic>?)
              ?.map(
                (e) => SpaceModel.fromJson(Map<String, dynamic>.from(e as Map)),
              )
              .toList() ??
          [],
      images:
          (json['images'] as List<dynamic>?)
              ?.map(
                (e) => ParkingImageModel.fromJson(
                  Map<String, dynamic>.from(e as Map),
                ),
              )
              .toList() ??
          [],
    );
  }

  ParkingLocationModel({
    this.id,
    this.locationName,
    this.address,
    this.description,
    this.pricePerHour,
    this.latitude,
    this.longitude,
    this.status,
    this.qrImage,
    this.scheduleType,
    this.imageUrl,
    this.locationTypeName,
    this.totalSpaces,
    this.availableSpaces,
    this.completedBookingsCount,
    this.locationTypeId,
    this.featureIds = const [],
    this.createdAt,
    this.imageUrls = const [],
    this.featureNames = const [],
    this.schedules = const [],
    this.spaces = const [],
    this.images = const [],
  });

  factory ParkingLocationModel.fromJson(Map<String, dynamic> json) {
    // Extract all image URLs
    final allImages = <String>[];
    String? firstImage;
    if (json['images'] is List) {
      for (final img in json['images'] as List) {
        final imgMap = img as Map<String, dynamic>;
        final path = imgMap['image_path'] as String?;
        if (path != null) allImages.add(path);
      }
      if (allImages.isNotEmpty) firstImage = allImages.first;
    }

    // Extract location type name and ID
    String? typeName;
    int? typeId;
    if (json['location_type'] is Map) {
      final locType = json['location_type'] as Map<String, dynamic>;
      typeName = locType['name'] as String?;
      typeId = locType['id'] as int?;
    }

    // Extract feature names and IDs
    final featureNames = <String>[];
    final featureIds = <int>[];
    if (json['features'] is List) {
      for (final f in json['features'] as List) {
        final fMap = f as Map<String, dynamic>;
        final name = fMap['name'] as String?;
        final fId = fMap['id'] as int?;
        if (name != null) featureNames.add(name);
        if (fId != null) featureIds.add(fId);
      }
    }

    // Extract schedules
    final schedulesList = <ScheduleModel>[];
    if (json['schedules'] is List) {
      for (final s in json['schedules'] as List) {
        schedulesList.add(ScheduleModel.fromJson(s as Map<String, dynamic>));
      }
    }

    // Extract spaces
    final spacesList = <SpaceModel>[];
    if (json['spaces'] is List) {
      for (final s in json['spaces'] as List) {
        spacesList.add(SpaceModel.fromJson(s as Map<String, dynamic>));
      }
    }

    final available = spacesList.where((s) => s.isAvailable).length;

    return ParkingLocationModel(
      id: json['id'] as int?,
      locationName: json['location_name'] as String?,
      address: json['address'] as String?,
      description: json['description'] as String?,
      pricePerHour: json['price_per_hour'] as String?,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      status: json['status'] as bool?,
      qrImage: json['qr_image'] as String?,
      scheduleType: json['schedule_type'] as String?,
      imageUrl: firstImage,
      locationTypeName: typeName,
      totalSpaces: spacesList.length,
      availableSpaces: available,
      completedBookingsCount: json['completed_bookings_count'] as int?,
      locationTypeId: typeId,
      featureIds: featureIds,
      createdAt: json['created_at'] as String?,
      imageUrls: allImages,
      featureNames: featureNames,
      schedules: schedulesList,
      spaces: spacesList,
      images:
          (json['images'] as List<dynamic>?)
              ?.map(
                (e) => ParkingImageModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  final int? id;
  final String? locationName;
  final String? address;
  final String? description;
  final String? pricePerHour;
  final String? latitude;
  final String? longitude;
  final bool? status;
  final String? qrImage;
  final String? scheduleType;
  final String? imageUrl;
  final String? locationTypeName;
  final int? totalSpaces;
  final int? availableSpaces;
  final int? completedBookingsCount;
  final int? locationTypeId;
  final List<int> featureIds;
  final String? createdAt;
  final List<String> imageUrls;
  final List<String> featureNames;
  final List<ScheduleModel> schedules;
  final List<SpaceModel> spaces;
  final List<ParkingImageModel> images;

  /// Convert to JSON for caching
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location_name': locationName,
      'address': address,
      'description': description,
      'price_per_hour': pricePerHour,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'qr_image': qrImage,
      'schedule_type': scheduleType,
      'image_url': imageUrl,
      'location_type_name': locationTypeName,
      'total_spaces': totalSpaces,
      'available_spaces': availableSpaces,
      'completed_bookings_count': completedBookingsCount,
      'location_type_id': locationTypeId,
      'feature_ids': featureIds,
      'created_at': createdAt,
      'image_urls': imageUrls,
      'feature_names': featureNames,
      'schedules': schedules.map((e) => e.toJson()).toList(),
      'spaces': spaces.map((e) => e.toJson()).toList(),
      'images': images.map((e) => e.toJson()).toList(),
    };
  }
}
