import 'package:freezed_annotation/freezed_annotation.dart';

/// Role assigned to an authenticated gym operator.
enum UserRole {
  @JsonValue('admin')
  admin,
  @JsonValue('staff')
  staff;

  /// Human-readable label for UI badges.
  String get label => switch (this) {
    UserRole.admin => 'Admin',
    UserRole.staff => 'Staff',
  };
}
