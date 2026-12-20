import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/firestore_converters.dart';

part 'payment.freezed.dart';
part 'payment.g.dart';

/// Monthly fee payment stored in `members/{memberId}/payments/{yyyy-MM}`.
@freezed
abstract class Payment with _$Payment {
  const factory Payment({
    required String memberId,
    required String month,
    required int amount,
    @FirestoreDateTimeConverter() required DateTime paidAt,
    required String receivedBy,
    required String receivedByName,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
}
