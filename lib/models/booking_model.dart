/// Booking model
class BookingModel {
  BookingModel({
    this.id,
    this.parkingId,
    this.userId,
    this.parkingName,
    this.parkingAddress,
    this.vehicleNumber,
    this.spotNumber,
    this.startTime,
    this.endTime,
    this.totalAmount,
    this.status,
    this.createdAt,
  });

  /// Create from JSON
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id']?.toString(),
      parkingId: json['parking_id']?.toString(),
      userId: json['user_id']?.toString(),
      parkingName: json['parking_name'] as String?,
      parkingAddress: json['parking_address'] as String?,
      vehicleNumber: json['vehicle_number'] as String?,
      spotNumber: json['spot_number'] as String?,
      startTime: json['start_time'] != null
          ? DateTime.parse(json['start_time'] as String)
          : null,
      endTime: json['end_time'] != null
          ? DateTime.parse(json['end_time'] as String)
          : null,
      totalAmount: (json['total_amount'] as num?)?.toDouble(),
      status: json['status'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }
  final String? id;
  final String? parkingId;
  final String? userId;
  final String? parkingName;
  final String? parkingAddress;
  final String? vehicleNumber;
  final String? spotNumber;
  final DateTime? startTime;
  final DateTime? endTime;
  final double? totalAmount;
  final String? status; // 'pending', 'active', 'completed', 'cancelled'
  final DateTime? createdAt;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parking_id': parkingId,
      'user_id': userId,
      'parking_name': parkingName,
      'parking_address': parkingAddress,
      'vehicle_number': vehicleNumber,
      'spot_number': spotNumber,
      'start_time': startTime?.toIso8601String(),
      'end_time': endTime?.toIso8601String(),
      'total_amount': totalAmount,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  /// Check if booking is active
  bool get isActive => status == 'active';

  /// Check if booking is completed
  bool get isCompleted => status == 'completed';

  /// Get booking duration in hours
  int get durationInHours {
    if (startTime == null || endTime == null) return 0;
    return endTime!.difference(startTime!).inHours;
  }
}
