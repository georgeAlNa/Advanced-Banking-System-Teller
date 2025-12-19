// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    LoginResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: AuthDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseModelToJson(LoginResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

AuthDataModel _$AuthDataModelFromJson(Map<String, dynamic> json) =>
    AuthDataModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );

Map<String, dynamic> _$AuthDataModelToJson(AuthDataModel instance) =>
    <String, dynamic>{'user': instance.user, 'token': instance.token};

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  email: json['email'] as String?,
  emailVerifiedAt: json['email_verified_at'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  phone: json['phone'] as String?,
  role: UserModel._roleFromJsonNullable(json['role'] as String?),
  isActive: json['is_active'] as bool?,
  notificationPreferences: json['notification_preferences'] == null
      ? null
      : NotificationPreferencesModel.fromJson(
          json['notification_preferences'] as Map<String, dynamic>,
        ),
  address: json['address'] as String?,
  city: json['city'] as String?,
  country: json['country'] as String?,
  postalCode: json['postal_code'] as String?,
  dateOfBirth: json['date_of_birth'] as String?,
  nationalId: json['national_id'] as String?,
  profilePhoto: json['profile_photo'] as String?,
  preferredLanguage: json['preferred_language'] as String?,
  timezone: json['timezone'] as String?,
  twoFactorEnabled: json['two_factor_enabled'] as bool?,
  phoneVerifiedAt: json['phone_verified_at'] as String?,
  lastLoginAt: json['last_login_at'] as String?,
  lastLoginIp: json['last_login_ip'] as String?,
  failedLoginAttempts: (json['failed_login_attempts'] as num?)?.toInt(),
  lockedUntil: json['locked_until'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  deletedAt: json['deleted_at'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'email_verified_at': instance.emailVerifiedAt,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'phone': instance.phone,
  'role': UserModel._roleToJsonNullable(instance.role),
  'is_active': instance.isActive,
  'notification_preferences': instance.notificationPreferences,
  'address': instance.address,
  'city': instance.city,
  'country': instance.country,
  'postal_code': instance.postalCode,
  'date_of_birth': instance.dateOfBirth,
  'national_id': instance.nationalId,
  'profile_photo': instance.profilePhoto,
  'preferred_language': instance.preferredLanguage,
  'timezone': instance.timezone,
  'two_factor_enabled': instance.twoFactorEnabled,
  'phone_verified_at': instance.phoneVerifiedAt,
  'last_login_at': instance.lastLoginAt,
  'last_login_ip': instance.lastLoginIp,
  'failed_login_attempts': instance.failedLoginAttempts,
  'locked_until': instance.lockedUntil,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'deleted_at': instance.deletedAt,
};

NotificationPreferencesModel _$NotificationPreferencesModelFromJson(
  Map<String, dynamic> json,
) => NotificationPreferencesModel(
  security: (json['security'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  transaction: (json['transaction'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$NotificationPreferencesModelToJson(
  NotificationPreferencesModel instance,
) => <String, dynamic>{
  'security': instance.security,
  'transaction': instance.transaction,
};
