class ScheduleModel {
  ScheduleModel({
    this.id,
    this.parkingLocationId,
    this.day = '',
    this.startTime = '',
    this.endTime = '',
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'] as int?,
      parkingLocationId: json['parking_location_id'] as int?,
      day: json['day']?.toString() ?? '',
      startTime: json['start_time']?.toString() ?? '',
      endTime: json['end_time']?.toString() ?? '',
    );
  }

  final int? id;
  final int? parkingLocationId;
  final String day;
  final String startTime;
  final String endTime;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parking_location_id': parkingLocationId,
      'day': day,
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}
