// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_payment_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MemberPaymentStatus {

 Member get member; String get month; Payment? get payment;
/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPaymentStatusCopyWith<MemberPaymentStatus> get copyWith => _$MemberPaymentStatusCopyWithImpl<MemberPaymentStatus>(this as MemberPaymentStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPaymentStatus&&(identical(other.member, member) || other.member == member)&&(identical(other.month, month) || other.month == month)&&(identical(other.payment, payment) || other.payment == payment));
}


@override
int get hashCode => Object.hash(runtimeType,member,month,payment);

@override
String toString() {
  return 'MemberPaymentStatus(member: $member, month: $month, payment: $payment)';
}


}

/// @nodoc
abstract mixin class $MemberPaymentStatusCopyWith<$Res>  {
  factory $MemberPaymentStatusCopyWith(MemberPaymentStatus value, $Res Function(MemberPaymentStatus) _then) = _$MemberPaymentStatusCopyWithImpl;
@useResult
$Res call({
 Member member, String month, Payment? payment
});


$MemberCopyWith<$Res> get member;$PaymentCopyWith<$Res>? get payment;

}
/// @nodoc
class _$MemberPaymentStatusCopyWithImpl<$Res>
    implements $MemberPaymentStatusCopyWith<$Res> {
  _$MemberPaymentStatusCopyWithImpl(this._self, this._then);

  final MemberPaymentStatus _self;
  final $Res Function(MemberPaymentStatus) _then;

/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? member = null,Object? month = null,Object? payment = freezed,}) {
  return _then(_self.copyWith(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as Payment?,
  ));
}
/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberCopyWith<$Res> get member {
  
  return $MemberCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $PaymentCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberPaymentStatus].
extension MemberPaymentStatusPatterns on MemberPaymentStatus {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPaymentStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPaymentStatus() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPaymentStatus value)  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPaymentStatus value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentStatus() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Member member,  String month,  Payment? payment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPaymentStatus() when $default != null:
return $default(_that.member,_that.month,_that.payment);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Member member,  String month,  Payment? payment)  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentStatus():
return $default(_that.member,_that.month,_that.payment);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Member member,  String month,  Payment? payment)?  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentStatus() when $default != null:
return $default(_that.member,_that.month,_that.payment);case _:
  return null;

}
}

}

/// @nodoc


class _MemberPaymentStatus extends MemberPaymentStatus {
  const _MemberPaymentStatus({required this.member, required this.month, this.payment}): super._();
  

@override final  Member member;
@override final  String month;
@override final  Payment? payment;

/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPaymentStatusCopyWith<_MemberPaymentStatus> get copyWith => __$MemberPaymentStatusCopyWithImpl<_MemberPaymentStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPaymentStatus&&(identical(other.member, member) || other.member == member)&&(identical(other.month, month) || other.month == month)&&(identical(other.payment, payment) || other.payment == payment));
}


@override
int get hashCode => Object.hash(runtimeType,member,month,payment);

@override
String toString() {
  return 'MemberPaymentStatus(member: $member, month: $month, payment: $payment)';
}


}

/// @nodoc
abstract mixin class _$MemberPaymentStatusCopyWith<$Res> implements $MemberPaymentStatusCopyWith<$Res> {
  factory _$MemberPaymentStatusCopyWith(_MemberPaymentStatus value, $Res Function(_MemberPaymentStatus) _then) = __$MemberPaymentStatusCopyWithImpl;
@override @useResult
$Res call({
 Member member, String month, Payment? payment
});


@override $MemberCopyWith<$Res> get member;@override $PaymentCopyWith<$Res>? get payment;

}
/// @nodoc
class __$MemberPaymentStatusCopyWithImpl<$Res>
    implements _$MemberPaymentStatusCopyWith<$Res> {
  __$MemberPaymentStatusCopyWithImpl(this._self, this._then);

  final _MemberPaymentStatus _self;
  final $Res Function(_MemberPaymentStatus) _then;

/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? member = null,Object? month = null,Object? payment = freezed,}) {
  return _then(_MemberPaymentStatus(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as Payment?,
  ));
}

/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberCopyWith<$Res> get member {
  
  return $MemberCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}/// Create a copy of MemberPaymentStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $PaymentCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}

// dart format on
