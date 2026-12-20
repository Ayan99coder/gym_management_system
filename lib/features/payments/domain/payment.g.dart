// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Payment _$PaymentFromJson(Map<String, dynamic> json) => _Payment(
  memberId: json['memberId'] as String,
  month: json['month'] as String,
  amount: (json['amount'] as num).toInt(),
  paidAt: const FirestoreDateTimeConverter().fromJson(json['paidAt'] as Object),
  receivedBy: json['receivedBy'] as String,
  receivedByName: json['receivedByName'] as String,
);

Map<String, dynamic> _$PaymentToJson(_Payment instance) => <String, dynamic>{
  'memberId': instance.memberId,
  'month': instance.month,
  'amount': instance.amount,
  'paidAt': const FirestoreDateTimeConverter().toJson(instance.paidAt),
  'receivedBy': instance.receivedBy,
  'receivedByName': instance.receivedByName,
};
