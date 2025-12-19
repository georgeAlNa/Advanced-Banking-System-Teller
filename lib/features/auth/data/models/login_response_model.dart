import 'package:json_annotation/json_annotation.dart';
import 'user_role.dart';

part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {
  final bool success;
  final String message;
  final AuthDataModel data;

  const LoginResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseModelToJson(this);
}

@JsonSerializable()
class AuthDataModel {
  final UserModel user;
  final String token;

  const AuthDataModel({required this.user, required this.token});

  factory AuthDataModel.fromJson(Map<String, dynamic> json) =>
      _$AuthDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthDataModelToJson(this);
}

@JsonSerializable()
class UserModel {
  final int? id;
  final String? name;
  final String? email;

  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  final String? phone;

  @JsonKey(fromJson: _roleFromJsonNullable, toJson: _roleToJsonNullable)
  final UserRole? role;

  @JsonKey(name: 'is_active')
  final bool? isActive;

  @JsonKey(name: 'notification_preferences')
  final NotificationPreferencesModel? notificationPreferences;

  final String? address;
  final String? city;
  final String? country;

  @JsonKey(name: 'postal_code')
  final String? postalCode;

  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;

  @JsonKey(name: 'national_id')
  final String? nationalId;

  @JsonKey(name: 'profile_photo')
  final String? profilePhoto;

  @JsonKey(name: 'preferred_language')
  final String? preferredLanguage;

  final String? timezone;

  @JsonKey(name: 'two_factor_enabled')
  final bool? twoFactorEnabled;

  @JsonKey(name: 'phone_verified_at')
  final String? phoneVerifiedAt;

  @JsonKey(name: 'last_login_at')
  final String? lastLoginAt;

  @JsonKey(name: 'last_login_ip')
  final String? lastLoginIp;

  @JsonKey(name: 'failed_login_attempts')
  final int? failedLoginAttempts;

  @JsonKey(name: 'locked_until')
  final String? lockedUntil;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'deleted_at')
  final String? deletedAt;

  const UserModel({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.firstName,
    this.lastName,
    this.phone,
    this.role,
    this.isActive,
    this.notificationPreferences,
    this.address,
    this.city,
    this.country,
    this.postalCode,
    this.dateOfBirth,
    this.nationalId,
    this.profilePhoto,
    this.preferredLanguage,
    this.timezone,
    this.twoFactorEnabled,
    this.phoneVerifiedAt,
    this.lastLoginAt,
    this.lastLoginIp,
    this.failedLoginAttempts,
    this.lockedUntil,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  static UserRole? _roleFromJsonNullable(String? value) {
    if (value == null) return null;
    return UserRoleX.fromApi(value);
  }

  static String? _roleToJsonNullable(UserRole? role) => role?.apiValue;
}

@JsonSerializable()
class NotificationPreferencesModel {
  final List<String>? security;
  final List<String>? transaction;

  const NotificationPreferencesModel({this.security, this.transaction});

  factory NotificationPreferencesModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationPreferencesModelToJson(this);
}
