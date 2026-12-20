// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Member _$MemberFromJson(Map<String, dynamic> json) => _Member(
  id: json['id'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String,
  monthlyFee: (json['monthlyFee'] as num).toInt(),
  usesMachines: json['usesMachines'] as bool? ?? false,
  hasTrainer: json['hasTrainer'] as bool? ?? false,
  formPhotoUrl: json['formPhotoUrl'] as String?,
  formPhotoPath: json['formPhotoPath'] as String?,
  joinedAt: const FirestoreDateTimeConverter().fromJson(
    json['joinedAt'] as Object,
  ),
  isActive: json['isActive'] as bool? ?? true,
  createdBy: json['createdBy'] as String? ?? '',
);

Map<String, dynamic> _$MemberToJson(_Member instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'monthlyFee': instance.monthlyFee,
  'usesMachines': instance.usesMachines,
  'hasTrainer': instance.hasTrainer,
  'formPhotoUrl': instance.formPhotoUrl,
  'formPhotoPath': instance.formPhotoPath,
  'joinedAt': const FirestoreDateTimeConverter().toJson(instance.joinedAt),
  'isActive': instance.isActive,
  'createdBy': instance.createdBy,
};
