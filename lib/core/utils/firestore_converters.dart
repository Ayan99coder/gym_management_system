import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

/// Serializes [DateTime] to and from Firestore [Timestamp] or ISO-8601 strings.
class FirestoreDateTimeConverter implements JsonConverter<DateTime, Object> {
  const FirestoreDateTimeConverter();

  @override
  DateTime fromJson(Object json) {
    if (json is Timestamp) return json.toDate();
    if (json is DateTime) return json;
    if (json is String) return DateTime.parse(json);
    if (json is int) return DateTime.fromMillisecondsSinceEpoch(json);
    throw FormatException('Unsupported DateTime value: $json');
  }

  @override
  Object toJson(DateTime object) => Timestamp.fromDate(object);
}

/// Nullable variant of [FirestoreDateTimeConverter].
class NullableFirestoreDateTimeConverter
    implements JsonConverter<DateTime?, Object?> {
  const NullableFirestoreDateTimeConverter();

  @override
  DateTime? fromJson(Object? json) {
    if (json == null) return null;
    return const FirestoreDateTimeConverter().fromJson(json);
  }

  @override
  Object? toJson(DateTime? object) =>
      object == null ? null : Timestamp.fromDate(object);
}
