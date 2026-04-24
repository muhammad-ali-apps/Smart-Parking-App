/// User model for handling user data
class UserModel {
  UserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.countryCode,
    this.phoneNumber,
    this.profileImage,
    this.role,
    this.signUpType,
    this.isVerified,
    this.isTermsCondition,
    this.emailVerifiedAt,
    this.phoneVerifiedAt,
    this.isDriver,
    this.isOwner,
    this.status,
    this.fcmToken,
    this.walletBalance,
    this.location,
    this.latitude,
    this.longitude,
    this.createdAt,
    this.updatedAt,
  });

  /// Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString(),
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      countryCode: json['country_code'],
      phoneNumber: json['phone_number'],
      profileImage: json['image'] ?? json['profile_image'],
      role: json['role'],
      signUpType: json['sign_up_type'],
      isVerified: json['is_verified'],
      isTermsCondition: json['is_terms_condition']?.toString(),
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json['email_verified_at'].toString())
          : null,
      phoneVerifiedAt: json['phone_verified_at'] != null
          ? DateTime.tryParse(json['phone_verified_at'].toString())
          : null,
      isDriver: json['is_driver'] == 1 || json['is_driver'] == true,
      isOwner: json['is_owner'] == 1 || json['is_owner'] == true,
      status: json['status'],
      fcmToken: json['fcm_token'],
      walletBalance: json['wallet_balance'],
      location: json['location'],
      latitude: json['latitude']?.toString(),
      longitude: json['longitude']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
    );
  }

  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? countryCode;
  final String? phoneNumber;
  final String? profileImage;
  final String? role;
  final String? signUpType;
  final bool? isVerified;
  final String? isTermsCondition;
  final DateTime? emailVerifiedAt;
  final DateTime? phoneVerifiedAt;
  final bool? isDriver;
  final bool? isOwner;
  final int? status;
  final String? fcmToken;
  final String? walletBalance;
  final String? location;
  final String? latitude;
  final String? longitude;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'country_code': countryCode,
      'phone_number': phoneNumber,
      'image': profileImage,
      'role': role,
      'sign_up_type': signUpType,
      'is_verified': isVerified,
      'is_terms_condition': isTermsCondition,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'phone_verified_at': phoneVerifiedAt?.toIso8601String(),
      'is_driver': isDriver,
      'is_owner': isOwner,
      'status': status,
      'fcm_token': fcmToken,
      'wallet_balance': walletBalance,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Copy with method for immutability
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? countryCode,
    String? phoneNumber,
    String? profileImage,
    String? role,
    String? signUpType,
    bool? isVerified,
    String? isTermsCondition,
    DateTime? emailVerifiedAt,
    DateTime? phoneVerifiedAt,
    bool? isDriver,
    bool? isOwner,
    int? status,
    String? fcmToken,
    String? walletBalance,
    String? location,
    String? latitude,
    String? longitude,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      signUpType: signUpType ?? this.signUpType,
      isVerified: isVerified ?? this.isVerified,
      isTermsCondition: isTermsCondition ?? this.isTermsCondition,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      phoneVerifiedAt: phoneVerifiedAt ?? this.phoneVerifiedAt,
      isDriver: isDriver ?? this.isDriver,
      isOwner: isOwner ?? this.isOwner,
      status: status ?? this.status,
      fcmToken: fcmToken ?? this.fcmToken,
      walletBalance: walletBalance ?? this.walletBalance,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
