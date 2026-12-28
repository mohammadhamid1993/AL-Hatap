// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CentreInfo {

 String? get whatsappPhone; String? get addressAr; String? get addressEn; double? get latitude; double? get longitude; int get loyaltyRequiredCount; int get deliveryRetentionDays; int get oilChangeIntervalDays; String? get aboutAr; String? get aboutEn;/// What each of two friends gets. Null means inviting friends is off.
 int? get referralAmount; int get referralValidDays;/// Changed on its own, not with the rest.
@JsonKey(includeToJson: false) bool get commentsEnabled;
/// Create a copy of CentreInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CentreInfoCopyWith<CentreInfo> get copyWith => _$CentreInfoCopyWithImpl<CentreInfo>(this as CentreInfo, _$identity);

  /// Serializes this CentreInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CentreInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CentreInfo&&(identical(other.whatsappPhone, _this.whatsappPhone) || other.whatsappPhone == _this.whatsappPhone)&&(identical(other.addressAr, _this.addressAr) || other.addressAr == _this.addressAr)&&(identical(other.addressEn, _this.addressEn) || other.addressEn == _this.addressEn)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.loyaltyRequiredCount, _this.loyaltyRequiredCount) || other.loyaltyRequiredCount == _this.loyaltyRequiredCount)&&(identical(other.deliveryRetentionDays, _this.deliveryRetentionDays) || other.deliveryRetentionDays == _this.deliveryRetentionDays)&&(identical(other.oilChangeIntervalDays, _this.oilChangeIntervalDays) || other.oilChangeIntervalDays == _this.oilChangeIntervalDays)&&(identical(other.aboutAr, _this.aboutAr) || other.aboutAr == _this.aboutAr)&&(identical(other.aboutEn, _this.aboutEn) || other.aboutEn == _this.aboutEn)&&(identical(other.referralAmount, _this.referralAmount) || other.referralAmount == _this.referralAmount)&&(identical(other.referralValidDays, _this.referralValidDays) || other.referralValidDays == _this.referralValidDays)&&(identical(other.commentsEnabled, _this.commentsEnabled) || other.commentsEnabled == _this.commentsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CentreInfo;
  return Object.hash(runtimeType,_this.whatsappPhone,_this.addressAr,_this.addressEn,_this.latitude,_this.longitude,_this.loyaltyRequiredCount,_this.deliveryRetentionDays,_this.oilChangeIntervalDays,_this.aboutAr,_this.aboutEn,_this.referralAmount,_this.referralValidDays,_this.commentsEnabled);
}

@override
String toString() {
  final _this = this as CentreInfo;
  return 'CentreInfo(whatsappPhone: ${_this.whatsappPhone}, addressAr: ${_this.addressAr}, addressEn: ${_this.addressEn}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, loyaltyRequiredCount: ${_this.loyaltyRequiredCount}, deliveryRetentionDays: ${_this.deliveryRetentionDays}, oilChangeIntervalDays: ${_this.oilChangeIntervalDays}, aboutAr: ${_this.aboutAr}, aboutEn: ${_this.aboutEn}, referralAmount: ${_this.referralAmount}, referralValidDays: ${_this.referralValidDays}, commentsEnabled: ${_this.commentsEnabled})';
}


}

/// @nodoc
abstract mixin class $CentreInfoCopyWith<$Res>  {
  factory $CentreInfoCopyWith(CentreInfo value, $Res Function(CentreInfo) _then) = _$CentreInfoCopyWithImpl;
@useResult
$Res call({
 String? whatsappPhone, String? addressAr, String? addressEn, double? latitude, double? longitude, int loyaltyRequiredCount, int deliveryRetentionDays, int oilChangeIntervalDays, String? aboutAr, String? aboutEn, int? referralAmount, int referralValidDays,@JsonKey(includeToJson: false) bool commentsEnabled
});




}
/// @nodoc
class _$CentreInfoCopyWithImpl<$Res>
    implements $CentreInfoCopyWith<$Res> {
  _$CentreInfoCopyWithImpl(this._self, this._then);

  final CentreInfo _self;
  final $Res Function(CentreInfo) _then;

/// Create a copy of CentreInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? whatsappPhone = freezed,Object? addressAr = freezed,Object? addressEn = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? loyaltyRequiredCount = null,Object? deliveryRetentionDays = null,Object? oilChangeIntervalDays = null,Object? aboutAr = freezed,Object? aboutEn = freezed,Object? referralAmount = freezed,Object? referralValidDays = null,Object? commentsEnabled = null,}) {
  return _then(CentreInfo(
whatsappPhone: freezed == whatsappPhone ? _self.whatsappPhone : whatsappPhone // ignore: cast_nullable_to_non_nullable
as String?,addressAr: freezed == addressAr ? _self.addressAr : addressAr // ignore: cast_nullable_to_non_nullable
as String?,addressEn: freezed == addressEn ? _self.addressEn : addressEn // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,loyaltyRequiredCount: null == loyaltyRequiredCount ? _self.loyaltyRequiredCount : loyaltyRequiredCount // ignore: cast_nullable_to_non_nullable
as int,deliveryRetentionDays: null == deliveryRetentionDays ? _self.deliveryRetentionDays : deliveryRetentionDays // ignore: cast_nullable_to_non_nullable
as int,oilChangeIntervalDays: null == oilChangeIntervalDays ? _self.oilChangeIntervalDays : oilChangeIntervalDays // ignore: cast_nullable_to_non_nullable
as int,aboutAr: freezed == aboutAr ? _self.aboutAr : aboutAr // ignore: cast_nullable_to_non_nullable
as String?,aboutEn: freezed == aboutEn ? _self.aboutEn : aboutEn // ignore: cast_nullable_to_non_nullable
as String?,referralAmount: freezed == referralAmount ? _self.referralAmount : referralAmount // ignore: cast_nullable_to_non_nullable
as int?,referralValidDays: null == referralValidDays ? _self.referralValidDays : referralValidDays // ignore: cast_nullable_to_non_nullable
as int,commentsEnabled: null == commentsEnabled ? _self.commentsEnabled : commentsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CentreInfo].
extension CentreInfoPatterns on CentreInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CentreInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CentreInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CentreInfo value)  $default,){
final _that = this;
switch (_that) {
case _CentreInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CentreInfo value)?  $default,){
final _that = this;
switch (_that) {
case _CentreInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? whatsappPhone,  String? addressAr,  String? addressEn,  double? latitude,  double? longitude,  int loyaltyRequiredCount,  int deliveryRetentionDays,  int oilChangeIntervalDays,  String? aboutAr,  String? aboutEn,  int? referralAmount,  int referralValidDays, @JsonKey(includeToJson: false)  bool commentsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CentreInfo() when $default != null:
return $default(_that.whatsappPhone,_that.addressAr,_that.addressEn,_that.latitude,_that.longitude,_that.loyaltyRequiredCount,_that.deliveryRetentionDays,_that.oilChangeIntervalDays,_that.aboutAr,_that.aboutEn,_that.referralAmount,_that.referralValidDays,_that.commentsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? whatsappPhone,  String? addressAr,  String? addressEn,  double? latitude,  double? longitude,  int loyaltyRequiredCount,  int deliveryRetentionDays,  int oilChangeIntervalDays,  String? aboutAr,  String? aboutEn,  int? referralAmount,  int referralValidDays, @JsonKey(includeToJson: false)  bool commentsEnabled)  $default,) {final _that = this;
switch (_that) {
case _CentreInfo():
return $default(_that.whatsappPhone,_that.addressAr,_that.addressEn,_that.latitude,_that.longitude,_that.loyaltyRequiredCount,_that.deliveryRetentionDays,_that.oilChangeIntervalDays,_that.aboutAr,_that.aboutEn,_that.referralAmount,_that.referralValidDays,_that.commentsEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? whatsappPhone,  String? addressAr,  String? addressEn,  double? latitude,  double? longitude,  int loyaltyRequiredCount,  int deliveryRetentionDays,  int oilChangeIntervalDays,  String? aboutAr,  String? aboutEn,  int? referralAmount,  int referralValidDays, @JsonKey(includeToJson: false)  bool commentsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _CentreInfo() when $default != null:
return $default(_that.whatsappPhone,_that.addressAr,_that.addressEn,_that.latitude,_that.longitude,_that.loyaltyRequiredCount,_that.deliveryRetentionDays,_that.oilChangeIntervalDays,_that.aboutAr,_that.aboutEn,_that.referralAmount,_that.referralValidDays,_that.commentsEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CentreInfo implements CentreInfo {
  const _CentreInfo({this.whatsappPhone, this.addressAr, this.addressEn, this.latitude, this.longitude, required this.loyaltyRequiredCount, required this.deliveryRetentionDays, this.oilChangeIntervalDays = 90, this.aboutAr, this.aboutEn, this.referralAmount, this.referralValidDays = 60, @JsonKey(includeToJson: false) this.commentsEnabled = true});
  factory _CentreInfo.fromJson(Map<String, dynamic> json) => _$CentreInfoFromJson(json);

@override final  String? whatsappPhone;
@override final  String? addressAr;
@override final  String? addressEn;
@override final  double? latitude;
@override final  double? longitude;
@override final  int loyaltyRequiredCount;
@override final  int deliveryRetentionDays;
@override@JsonKey() final  int oilChangeIntervalDays;
@override final  String? aboutAr;
@override final  String? aboutEn;
/// What each of two friends gets. Null means inviting friends is off.
@override final  int? referralAmount;
@override@JsonKey() final  int referralValidDays;
/// Changed on its own, not with the rest.
@override@JsonKey(includeToJson: false) final  bool commentsEnabled;

/// Create a copy of CentreInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CentreInfoCopyWith<_CentreInfo> get copyWith => __$CentreInfoCopyWithImpl<_CentreInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CentreInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CentreInfo&&(identical(other.whatsappPhone, whatsappPhone) || other.whatsappPhone == whatsappPhone)&&(identical(other.addressAr, addressAr) || other.addressAr == addressAr)&&(identical(other.addressEn, addressEn) || other.addressEn == addressEn)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.loyaltyRequiredCount, loyaltyRequiredCount) || other.loyaltyRequiredCount == loyaltyRequiredCount)&&(identical(other.deliveryRetentionDays, deliveryRetentionDays) || other.deliveryRetentionDays == deliveryRetentionDays)&&(identical(other.oilChangeIntervalDays, oilChangeIntervalDays) || other.oilChangeIntervalDays == oilChangeIntervalDays)&&(identical(other.aboutAr, aboutAr) || other.aboutAr == aboutAr)&&(identical(other.aboutEn, aboutEn) || other.aboutEn == aboutEn)&&(identical(other.referralAmount, referralAmount) || other.referralAmount == referralAmount)&&(identical(other.referralValidDays, referralValidDays) || other.referralValidDays == referralValidDays)&&(identical(other.commentsEnabled, commentsEnabled) || other.commentsEnabled == commentsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,whatsappPhone,addressAr,addressEn,latitude,longitude,loyaltyRequiredCount,deliveryRetentionDays,oilChangeIntervalDays,aboutAr,aboutEn,referralAmount,referralValidDays,commentsEnabled);
}

@override
String toString() {
    return 'CentreInfo(whatsappPhone: $whatsappPhone, addressAr: $addressAr, addressEn: $addressEn, latitude: $latitude, longitude: $longitude, loyaltyRequiredCount: $loyaltyRequiredCount, deliveryRetentionDays: $deliveryRetentionDays, oilChangeIntervalDays: $oilChangeIntervalDays, aboutAr: $aboutAr, aboutEn: $aboutEn, referralAmount: $referralAmount, referralValidDays: $referralValidDays, commentsEnabled: $commentsEnabled)';
}


}

/// @nodoc
abstract mixin class _$CentreInfoCopyWith<$Res> implements $CentreInfoCopyWith<$Res> {
  factory _$CentreInfoCopyWith(_CentreInfo value, $Res Function(_CentreInfo) _then) = __$CentreInfoCopyWithImpl;
@override @useResult
$Res call({
 String? whatsappPhone, String? addressAr, String? addressEn, double? latitude, double? longitude, int loyaltyRequiredCount, int deliveryRetentionDays, int oilChangeIntervalDays, String? aboutAr, String? aboutEn, int? referralAmount, int referralValidDays,@JsonKey(includeToJson: false) bool commentsEnabled
});




}
/// @nodoc
class __$CentreInfoCopyWithImpl<$Res>
    implements _$CentreInfoCopyWith<$Res> {
  __$CentreInfoCopyWithImpl(this._self, this._then);

  final _CentreInfo _self;
  final $Res Function(_CentreInfo) _then;

/// Create a copy of CentreInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? whatsappPhone = freezed,Object? addressAr = freezed,Object? addressEn = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? loyaltyRequiredCount = null,Object? deliveryRetentionDays = null,Object? oilChangeIntervalDays = null,Object? aboutAr = freezed,Object? aboutEn = freezed,Object? referralAmount = freezed,Object? referralValidDays = null,Object? commentsEnabled = null,}) {
  return _then(_CentreInfo(
whatsappPhone: freezed == whatsappPhone ? _self.whatsappPhone : whatsappPhone // ignore: cast_nullable_to_non_nullable
as String?,addressAr: freezed == addressAr ? _self.addressAr : addressAr // ignore: cast_nullable_to_non_nullable
as String?,addressEn: freezed == addressEn ? _self.addressEn : addressEn // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,loyaltyRequiredCount: null == loyaltyRequiredCount ? _self.loyaltyRequiredCount : loyaltyRequiredCount // ignore: cast_nullable_to_non_nullable
as int,deliveryRetentionDays: null == deliveryRetentionDays ? _self.deliveryRetentionDays : deliveryRetentionDays // ignore: cast_nullable_to_non_nullable
as int,oilChangeIntervalDays: null == oilChangeIntervalDays ? _self.oilChangeIntervalDays : oilChangeIntervalDays // ignore: cast_nullable_to_non_nullable
as int,aboutAr: freezed == aboutAr ? _self.aboutAr : aboutAr // ignore: cast_nullable_to_non_nullable
as String?,aboutEn: freezed == aboutEn ? _self.aboutEn : aboutEn // ignore: cast_nullable_to_non_nullable
as String?,referralAmount: freezed == referralAmount ? _self.referralAmount : referralAmount // ignore: cast_nullable_to_non_nullable
as int?,referralValidDays: null == referralValidDays ? _self.referralValidDays : referralValidDays // ignore: cast_nullable_to_non_nullable
as int,commentsEnabled: null == commentsEnabled ? _self.commentsEnabled : commentsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CustomerLevel {

 LevelId get id; int get minVisits; String? get perksAr; String? get perksEn;
/// Create a copy of CustomerLevel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerLevelCopyWith<CustomerLevel> get copyWith => _$CustomerLevelCopyWithImpl<CustomerLevel>(this as CustomerLevel, _$identity);

  /// Serializes this CustomerLevel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomerLevel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerLevel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.minVisits, _this.minVisits) || other.minVisits == _this.minVisits)&&(identical(other.perksAr, _this.perksAr) || other.perksAr == _this.perksAr)&&(identical(other.perksEn, _this.perksEn) || other.perksEn == _this.perksEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomerLevel;
  return Object.hash(runtimeType,_this.id,_this.minVisits,_this.perksAr,_this.perksEn);
}

@override
String toString() {
  final _this = this as CustomerLevel;
  return 'CustomerLevel(id: ${_this.id}, minVisits: ${_this.minVisits}, perksAr: ${_this.perksAr}, perksEn: ${_this.perksEn})';
}


}

/// @nodoc
abstract mixin class $CustomerLevelCopyWith<$Res>  {
  factory $CustomerLevelCopyWith(CustomerLevel value, $Res Function(CustomerLevel) _then) = _$CustomerLevelCopyWithImpl;
@useResult
$Res call({
 LevelId id, int minVisits, String? perksAr, String? perksEn
});




}
/// @nodoc
class _$CustomerLevelCopyWithImpl<$Res>
    implements $CustomerLevelCopyWith<$Res> {
  _$CustomerLevelCopyWithImpl(this._self, this._then);

  final CustomerLevel _self;
  final $Res Function(CustomerLevel) _then;

/// Create a copy of CustomerLevel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? minVisits = null,Object? perksAr = freezed,Object? perksEn = freezed,}) {
  return _then(CustomerLevel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LevelId,minVisits: null == minVisits ? _self.minVisits : minVisits // ignore: cast_nullable_to_non_nullable
as int,perksAr: freezed == perksAr ? _self.perksAr : perksAr // ignore: cast_nullable_to_non_nullable
as String?,perksEn: freezed == perksEn ? _self.perksEn : perksEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerLevel].
extension CustomerLevelPatterns on CustomerLevel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerLevel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerLevel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerLevel value)  $default,){
final _that = this;
switch (_that) {
case _CustomerLevel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerLevel value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerLevel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LevelId id,  int minVisits,  String? perksAr,  String? perksEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerLevel() when $default != null:
return $default(_that.id,_that.minVisits,_that.perksAr,_that.perksEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LevelId id,  int minVisits,  String? perksAr,  String? perksEn)  $default,) {final _that = this;
switch (_that) {
case _CustomerLevel():
return $default(_that.id,_that.minVisits,_that.perksAr,_that.perksEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LevelId id,  int minVisits,  String? perksAr,  String? perksEn)?  $default,) {final _that = this;
switch (_that) {
case _CustomerLevel() when $default != null:
return $default(_that.id,_that.minVisits,_that.perksAr,_that.perksEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerLevel implements CustomerLevel {
  const _CustomerLevel({required this.id, required this.minVisits, this.perksAr, this.perksEn});
  factory _CustomerLevel.fromJson(Map<String, dynamic> json) => _$CustomerLevelFromJson(json);

@override final  LevelId id;
@override final  int minVisits;
@override final  String? perksAr;
@override final  String? perksEn;

/// Create a copy of CustomerLevel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerLevelCopyWith<_CustomerLevel> get copyWith => __$CustomerLevelCopyWithImpl<_CustomerLevel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerLevelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerLevel&&(identical(other.id, id) || other.id == id)&&(identical(other.minVisits, minVisits) || other.minVisits == minVisits)&&(identical(other.perksAr, perksAr) || other.perksAr == perksAr)&&(identical(other.perksEn, perksEn) || other.perksEn == perksEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,minVisits,perksAr,perksEn);
}

@override
String toString() {
    return 'CustomerLevel(id: $id, minVisits: $minVisits, perksAr: $perksAr, perksEn: $perksEn)';
}


}

/// @nodoc
abstract mixin class _$CustomerLevelCopyWith<$Res> implements $CustomerLevelCopyWith<$Res> {
  factory _$CustomerLevelCopyWith(_CustomerLevel value, $Res Function(_CustomerLevel) _then) = __$CustomerLevelCopyWithImpl;
@override @useResult
$Res call({
 LevelId id, int minVisits, String? perksAr, String? perksEn
});




}
/// @nodoc
class __$CustomerLevelCopyWithImpl<$Res>
    implements _$CustomerLevelCopyWith<$Res> {
  __$CustomerLevelCopyWithImpl(this._self, this._then);

  final _CustomerLevel _self;
  final $Res Function(_CustomerLevel) _then;

/// Create a copy of CustomerLevel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? minVisits = null,Object? perksAr = freezed,Object? perksEn = freezed,}) {
  return _then(_CustomerLevel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LevelId,minVisits: null == minVisits ? _self.minVisits : minVisits // ignore: cast_nullable_to_non_nullable
as int,perksAr: freezed == perksAr ? _self.perksAr : perksAr // ignore: cast_nullable_to_non_nullable
as String?,perksEn: freezed == perksEn ? _self.perksEn : perksEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AppNotification {

 String get id;@JsonKey(unknownEnumValue: NotificationType.other) NotificationType get type; String get titleAr; String get titleEn; String get bodyAr; String get bodyEn; String? get entityId; DateTime? get readAt; DateTime get createdAt;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.titleAr, _this.titleAr) || other.titleAr == _this.titleAr)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.bodyAr, _this.bodyAr) || other.bodyAr == _this.bodyAr)&&(identical(other.bodyEn, _this.bodyEn) || other.bodyEn == _this.bodyEn)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.readAt, _this.readAt) || other.readAt == _this.readAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppNotification;
  return Object.hash(runtimeType,_this.id,_this.type,_this.titleAr,_this.titleEn,_this.bodyAr,_this.bodyEn,_this.entityId,_this.readAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as AppNotification;
  return 'AppNotification(id: ${_this.id}, type: ${_this.type}, titleAr: ${_this.titleAr}, titleEn: ${_this.titleEn}, bodyAr: ${_this.bodyAr}, bodyEn: ${_this.bodyEn}, entityId: ${_this.entityId}, readAt: ${_this.readAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(unknownEnumValue: NotificationType.other) NotificationType type, String titleAr, String titleEn, String bodyAr, String bodyEn, String? entityId, DateTime? readAt, DateTime createdAt
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? titleAr = null,Object? titleEn = null,Object? bodyAr = null,Object? bodyEn = null,Object? entityId = freezed,Object? readAt = freezed,Object? createdAt = null,}) {
  return _then(AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,bodyAr: null == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotification value)  $default,){
final _that = this;
switch (_that) {
case _AppNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(unknownEnumValue: NotificationType.other)  NotificationType type,  String titleAr,  String titleEn,  String bodyAr,  String bodyEn,  String? entityId,  DateTime? readAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.entityId,_that.readAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(unknownEnumValue: NotificationType.other)  NotificationType type,  String titleAr,  String titleEn,  String bodyAr,  String bodyEn,  String? entityId,  DateTime? readAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AppNotification():
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.entityId,_that.readAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(unknownEnumValue: NotificationType.other)  NotificationType type,  String titleAr,  String titleEn,  String bodyAr,  String bodyEn,  String? entityId,  DateTime? readAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.entityId,_that.readAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, @JsonKey(unknownEnumValue: NotificationType.other) required this.type, required this.titleAr, required this.titleEn, required this.bodyAr, required this.bodyEn, this.entityId, this.readAt, required this.createdAt});
  factory _AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

@override final  String id;
@override@JsonKey(unknownEnumValue: NotificationType.other) final  NotificationType type;
@override final  String titleAr;
@override final  String titleEn;
@override final  String bodyAr;
@override final  String bodyEn;
@override final  String? entityId;
@override final  DateTime? readAt;
@override final  DateTime createdAt;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.bodyAr, bodyAr) || other.bodyAr == bodyAr)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,titleAr,titleEn,bodyAr,bodyEn,entityId,readAt,createdAt);
}

@override
String toString() {
    return 'AppNotification(id: $id, type: $type, titleAr: $titleAr, titleEn: $titleEn, bodyAr: $bodyAr, bodyEn: $bodyEn, entityId: $entityId, readAt: $readAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(unknownEnumValue: NotificationType.other) NotificationType type, String titleAr, String titleEn, String bodyAr, String bodyEn, String? entityId, DateTime? readAt, DateTime createdAt
});




}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? titleAr = null,Object? titleEn = null,Object? bodyAr = null,Object? bodyEn = null,Object? entityId = freezed,Object? readAt = freezed,Object? createdAt = null,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,bodyAr: null == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
