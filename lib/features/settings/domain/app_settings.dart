import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/whatsapp.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

/// Global application settings stored in `settings/app`.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(WhatsAppHelper.defaultReminderTemplate) String reminderTemplate,
    @Default('My Gym') String gymName,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
