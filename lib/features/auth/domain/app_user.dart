import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/firestore_converters.dart';
import 'user_role.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

/// Authenticated admin or staff user backed by `users/{uid}` in Firestore.
@freezed
abstract class AppUser with _$AppUser {
  const AppUser._();

  const factory AppUser({
    required String uid,
    required String name,
    required String email,
    required UserRole role,
    @Default(true) bool isActive,
    @FirestoreDateTimeConverter() required DateTime createdAt,
    @Default('') String createdBy,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  /// Whether this user has administrator privileges.
  bool get isAdmin => role == UserRole.admin;
}
