// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  uid: json['uid'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  isActive: json['isActive'] as bool? ?? true,
  createdAt: const FirestoreDateTimeConverter().fromJson(
    json['createdAt'] as Object,
  ),
  createdBy: json['createdBy'] as String? ?? '',
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'uid': instance.uid,
  'name': instance.name,
  'email': instance.email,
  'role': _$UserRoleEnumMap[instance.role]!,
  'isActive': instance.isActive,
  'createdAt': const FirestoreDateTimeConverter().toJson(instance.createdAt),
  'createdBy': instance.createdBy,
};

const _$UserRoleEnumMap = {UserRole.admin: 'admin', UserRole.staff: 'staff'};
