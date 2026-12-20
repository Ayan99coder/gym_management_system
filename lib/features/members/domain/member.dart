import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/firestore_converters.dart';

part 'member.freezed.dart';
part 'member.g.dart';

/// Gym member stored in `members/{memberId}` in Cloud Firestore.
@freezed
abstract class Member with _$Member {
  const factory Member({
    required String id,
    required String name,
    required String phone,
    required int monthlyFee,
    @Default(false) bool usesMachines,
    @Default(false) bool hasTrainer,
    String? formPhotoUrl,
    String? formPhotoPath,
    @FirestoreDateTimeConverter() required DateTime joinedAt,
    @Default(true) bool isActive,
    @Default('') String createdBy,
  }) = _Member;

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
}
