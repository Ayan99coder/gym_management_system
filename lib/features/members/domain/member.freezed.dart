// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Member {

 String get id; String get name; String get phone; int get monthlyFee; bool get usesMachines; bool get hasTrainer; String? get formPhotoUrl; String? get formPhotoPath;@FirestoreDateTimeConverter() DateTime get joinedAt; bool get isActive; String get createdBy;
/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberCopyWith<Member> get copyWith => _$MemberCopyWithImpl<Member>(this as Member, _$identity);

  /// Serializes this Member to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Member&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.monthlyFee, monthlyFee) || other.monthlyFee == monthlyFee)&&(identical(other.usesMachines, usesMachines) || other.usesMachines == usesMachines)&&(identical(other.hasTrainer, hasTrainer) || other.hasTrainer == hasTrainer)&&(identical(other.formPhotoUrl, formPhotoUrl) || other.formPhotoUrl == formPhotoUrl)&&(identical(other.formPhotoPath, formPhotoPath) || other.formPhotoPath == formPhotoPath)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,phone,monthlyFee,usesMachines,hasTrainer,formPhotoUrl,formPhotoPath,joinedAt,isActive,createdBy);

@override
String toString() {
  return 'Member(id: $id, name: $name, phone: $phone, monthlyFee: $monthlyFee, usesMachines: $usesMachines, hasTrainer: $hasTrainer, formPhotoUrl: $formPhotoUrl, formPhotoPath: $formPhotoPath, joinedAt: $joinedAt, isActive: $isActive, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class $MemberCopyWith<$Res>  {
  factory $MemberCopyWith(Member value, $Res Function(Member) _then) = _$MemberCopyWithImpl;
@useResult
$Res call({
 String id, String name, String phone, int monthlyFee, bool usesMachines, bool hasTrainer, String? formPhotoUrl, String? formPhotoPath,@FirestoreDateTimeConverter() DateTime joinedAt, bool isActive, String createdBy
});




}
/// @nodoc
class _$MemberCopyWithImpl<$Res>
    implements $MemberCopyWith<$Res> {
  _$MemberCopyWithImpl(this._self, this._then);

  final Member _self;
  final $Res Function(Member) _then;

/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? monthlyFee = null,Object? usesMachines = null,Object? hasTrainer = null,Object? formPhotoUrl = freezed,Object? formPhotoPath = freezed,Object? joinedAt = null,Object? isActive = null,Object? createdBy = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,monthlyFee: null == monthlyFee ? _self.monthlyFee : monthlyFee // ignore: cast_nullable_to_non_nullable
as int,usesMachines: null == usesMachines ? _self.usesMachines : usesMachines // ignore: cast_nullable_to_non_nullable
as bool,hasTrainer: null == hasTrainer ? _self.hasTrainer : hasTrainer // ignore: cast_nullable_to_non_nullable
as bool,formPhotoUrl: freezed == formPhotoUrl ? _self.formPhotoUrl : formPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,formPhotoPath: freezed == formPhotoPath ? _self.formPhotoPath : formPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Member].
extension MemberPatterns on Member {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Member value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Member() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Member value)  $default,){
final _that = this;
switch (_that) {
case _Member():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Member value)?  $default,){
final _that = this;
switch (_that) {
case _Member() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String phone,  int monthlyFee,  bool usesMachines,  bool hasTrainer,  String? formPhotoUrl,  String? formPhotoPath, @FirestoreDateTimeConverter()  DateTime joinedAt,  bool isActive,  String createdBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Member() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.monthlyFee,_that.usesMachines,_that.hasTrainer,_that.formPhotoUrl,_that.formPhotoPath,_that.joinedAt,_that.isActive,_that.createdBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String phone,  int monthlyFee,  bool usesMachines,  bool hasTrainer,  String? formPhotoUrl,  String? formPhotoPath, @FirestoreDateTimeConverter()  DateTime joinedAt,  bool isActive,  String createdBy)  $default,) {final _that = this;
switch (_that) {
case _Member():
return $default(_that.id,_that.name,_that.phone,_that.monthlyFee,_that.usesMachines,_that.hasTrainer,_that.formPhotoUrl,_that.formPhotoPath,_that.joinedAt,_that.isActive,_that.createdBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String phone,  int monthlyFee,  bool usesMachines,  bool hasTrainer,  String? formPhotoUrl,  String? formPhotoPath, @FirestoreDateTimeConverter()  DateTime joinedAt,  bool isActive,  String createdBy)?  $default,) {final _that = this;
switch (_that) {
case _Member() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.monthlyFee,_that.usesMachines,_that.hasTrainer,_that.formPhotoUrl,_that.formPhotoPath,_that.joinedAt,_that.isActive,_that.createdBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Member implements Member {
  const _Member({required this.id, required this.name, required this.phone, required this.monthlyFee, this.usesMachines = false, this.hasTrainer = false, this.formPhotoUrl, this.formPhotoPath, @FirestoreDateTimeConverter() required this.joinedAt, this.isActive = true, this.createdBy = ''});
  factory _Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);

@override final  String id;
@override final  String name;
@override final  String phone;
@override final  int monthlyFee;
@override@JsonKey() final  bool usesMachines;
@override@JsonKey() final  bool hasTrainer;
@override final  String? formPhotoUrl;
@override final  String? formPhotoPath;
@override@FirestoreDateTimeConverter() final  DateTime joinedAt;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  String createdBy;

/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberCopyWith<_Member> get copyWith => __$MemberCopyWithImpl<_Member>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Member&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.monthlyFee, monthlyFee) || other.monthlyFee == monthlyFee)&&(identical(other.usesMachines, usesMachines) || other.usesMachines == usesMachines)&&(identical(other.hasTrainer, hasTrainer) || other.hasTrainer == hasTrainer)&&(identical(other.formPhotoUrl, formPhotoUrl) || other.formPhotoUrl == formPhotoUrl)&&(identical(other.formPhotoPath, formPhotoPath) || other.formPhotoPath == formPhotoPath)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,phone,monthlyFee,usesMachines,hasTrainer,formPhotoUrl,formPhotoPath,joinedAt,isActive,createdBy);

@override
String toString() {
  return 'Member(id: $id, name: $name, phone: $phone, monthlyFee: $monthlyFee, usesMachines: $usesMachines, hasTrainer: $hasTrainer, formPhotoUrl: $formPhotoUrl, formPhotoPath: $formPhotoPath, joinedAt: $joinedAt, isActive: $isActive, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class _$MemberCopyWith<$Res> implements $MemberCopyWith<$Res> {
  factory _$MemberCopyWith(_Member value, $Res Function(_Member) _then) = __$MemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String phone, int monthlyFee, bool usesMachines, bool hasTrainer, String? formPhotoUrl, String? formPhotoPath,@FirestoreDateTimeConverter() DateTime joinedAt, bool isActive, String createdBy
});




}
/// @nodoc
class __$MemberCopyWithImpl<$Res>
    implements _$MemberCopyWith<$Res> {
  __$MemberCopyWithImpl(this._self, this._then);

  final _Member _self;
  final $Res Function(_Member) _then;

/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? monthlyFee = null,Object? usesMachines = null,Object? hasTrainer = null,Object? formPhotoUrl = freezed,Object? formPhotoPath = freezed,Object? joinedAt = null,Object? isActive = null,Object? createdBy = null,}) {
  return _then(_Member(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,monthlyFee: null == monthlyFee ? _self.monthlyFee : monthlyFee // ignore: cast_nullable_to_non_nullable
as int,usesMachines: null == usesMachines ? _self.usesMachines : usesMachines // ignore: cast_nullable_to_non_nullable
as bool,hasTrainer: null == hasTrainer ? _self.hasTrainer : hasTrainer // ignore: cast_nullable_to_non_nullable
as bool,formPhotoUrl: freezed == formPhotoUrl ? _self.formPhotoUrl : formPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,formPhotoPath: freezed == formPhotoPath ? _self.formPhotoPath : formPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
