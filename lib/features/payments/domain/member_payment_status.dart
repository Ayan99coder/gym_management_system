import 'package:freezed_annotation/freezed_annotation.dart';

import '../../members/domain/member.dart';
import 'payment.dart';

part 'member_payment_status.freezed.dart';

/// Combined view of a [Member] and their payment record for a target `yyyy-MM` month.
@freezed
abstract class MemberPaymentStatus with _$MemberPaymentStatus {
  const MemberPaymentStatus._();

  const factory MemberPaymentStatus({
    required Member member,
    required String month,
    Payment? payment,
  }) = _MemberPaymentStatus;

  /// Whether the fee has been marked as paid for [month].
  bool get isPaid => payment != null;

  /// Received payment amount if paid, otherwise the member's configured monthly fee.
  int get displayAmount => payment?.amount ?? member.monthlyFee;
}
