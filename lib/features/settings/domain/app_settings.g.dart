// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  reminderTemplate:
      json['reminderTemplate'] as String? ??
      WhatsAppHelper.defaultReminderTemplate,
  gymName: json['gymName'] as String? ?? 'My Gym',
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'reminderTemplate': instance.reminderTemplate,
      'gymName': instance.gymName,
    };
