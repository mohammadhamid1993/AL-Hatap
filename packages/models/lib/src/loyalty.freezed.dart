// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loyalty.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceRecord {

 String get id; String get nameAr; String? get nameEn; int get amountPaid; DateTime get performedAt; DateTime? get voidedAt; String? get voidReason;@JsonKey(name: 'vehicles') Vehicle? get vehicle;
/// Create a copy of ServiceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceRecordCopyWith<ServiceRecord> get copyWith => _$ServiceRecordCopyWithImpl<ServiceRecord>(this as ServiceRecord, _$identity);

  /// Serializes this ServiceRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServiceRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.amountPaid, _this.amountPaid) || other.amountPaid == _this.amountPaid)&&(identical(other.performedAt, _this.performedAt) || other.performedAt == _this.performedAt)&&(identical(other.voidedAt, _this.voidedAt) || other.voidedAt == _this.voidedAt)&&(identical(other.voidReason, _this.voidReason) || other.voidReason == _this.voidReason)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServiceRecord;
  return Object.hash(runtimeType,_this.id,_this.nameAr,_this.nameEn,_this.amountPaid,_this.performedAt,_this.voidedAt,_this.voidReason,_this.vehicle);
}

@override
String toString() {
  final _this = this as ServiceRecord;
  return 'ServiceRecord(id: ${_this.id}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, amountPaid: ${_this.amountPaid}, performedAt: ${_this.performedAt}, voidedAt: ${_this.voidedAt}, voidReason: ${_this.voidReason}, vehicle: ${_this.vehicle})';
}


}

/// @nodoc
abstract mixin class $ServiceRecordCopyWith<$Res>  {
  factory $ServiceRecordCopyWith(ServiceRecord value, $Res Function(ServiceRecord) _then) = _$ServiceRecordCopyWithImpl;
@useResult
$Res call({
 String id, String nameAr, String? nameEn, int amountPaid, DateTime performedAt, DateTime? voidedAt, String? voidReason,@JsonKey(name: 'vehicles') Vehicle? vehicle
});


$VehicleCopyWith<$Res>? get vehicle;

}
/// @nodoc
class _$ServiceRecordCopyWithImpl<$Res>
    implements $ServiceRecordCopyWith<$Res> {
  _$ServiceRecordCopyWithImpl(this._self, this._then);

  final ServiceRecord _self;
  final $Res Function(ServiceRecord) _then;

/// Create a copy of ServiceRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? amountPaid = null,Object? performedAt = null,Object? voidedAt = freezed,Object? voidReason = freezed,Object? vehicle = freezed,}) {
  return _then(ServiceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as int,performedAt: null == performedAt ? _self.performedAt : performedAt // ignore: cast_nullable_to_non_nullable
as DateTime,voidedAt: freezed == voidedAt ? _self.voidedAt : voidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,voidReason: freezed == voidReason ? _self.voidReason : voidReason // ignore: cast_nullable_to_non_nullable
as String?,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle?,
  ));
}
/// Create a copy of ServiceRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleCopyWith<$Res>? get vehicle {
    if (_self.vehicle == null) {
    return null;
  }

  return $VehicleCopyWith<$Res>(_self.vehicle!, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServiceRecord].
extension ServiceRecordPatterns on ServiceRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceRecord value)  $default,){
final _that = this;
switch (_that) {
case _ServiceRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameAr,  String? nameEn,  int amountPaid,  DateTime performedAt,  DateTime? voidedAt,  String? voidReason, @JsonKey(name: 'vehicles')  Vehicle? vehicle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceRecord() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.amountPaid,_that.performedAt,_that.voidedAt,_that.voidReason,_that.vehicle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameAr,  String? nameEn,  int amountPaid,  DateTime performedAt,  DateTime? voidedAt,  String? voidReason, @JsonKey(name: 'vehicles')  Vehicle? vehicle)  $default,) {final _that = this;
switch (_that) {
case _ServiceRecord():
return $default(_that.id,_that.nameAr,_that.nameEn,_that.amountPaid,_that.performedAt,_that.voidedAt,_that.voidReason,_that.vehicle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameAr,  String? nameEn,  int amountPaid,  DateTime performedAt,  DateTime? voidedAt,  String? voidReason, @JsonKey(name: 'vehicles')  Vehicle? vehicle)?  $default,) {final _that = this;
switch (_that) {
case _ServiceRecord() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.amountPaid,_that.performedAt,_that.voidedAt,_that.voidReason,_that.vehicle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceRecord implements ServiceRecord {
  const _ServiceRecord({required this.id, required this.nameAr, this.nameEn, required this.amountPaid, required this.performedAt, this.voidedAt, this.voidReason, @JsonKey(name: 'vehicles') this.vehicle});
  factory _ServiceRecord.fromJson(Map<String, dynamic> json) => _$ServiceRecordFromJson(json);

@override final  String id;
@override final  String nameAr;
@override final  String? nameEn;
@override final  int amountPaid;
@override final  DateTime performedAt;
@override final  DateTime? voidedAt;
@override final  String? voidReason;
@override@JsonKey(name: 'vehicles') final  Vehicle? vehicle;

/// Create a copy of ServiceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceRecordCopyWith<_ServiceRecord> get copyWith => __$ServiceRecordCopyWithImpl<_ServiceRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.performedAt, performedAt) || other.performedAt == performedAt)&&(identical(other.voidedAt, voidedAt) || other.voidedAt == voidedAt)&&(identical(other.voidReason, voidReason) || other.voidReason == voidReason)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr,nameEn,amountPaid,performedAt,voidedAt,voidReason,vehicle);
}

@override
String toString() {
    return 'ServiceRecord(id: $id, nameAr: $nameAr, nameEn: $nameEn, amountPaid: $amountPaid, performedAt: $performedAt, voidedAt: $voidedAt, voidReason: $voidReason, vehicle: $vehicle)';
}


}

/// @nodoc
abstract mixin class _$ServiceRecordCopyWith<$Res> implements $ServiceRecordCopyWith<$Res> {
  factory _$ServiceRecordCopyWith(_ServiceRecord value, $Res Function(_ServiceRecord) _then) = __$ServiceRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameAr, String? nameEn, int amountPaid, DateTime performedAt, DateTime? voidedAt, String? voidReason,@JsonKey(name: 'vehicles') Vehicle? vehicle
});


@override $VehicleCopyWith<$Res>? get vehicle;

}
/// @nodoc
class __$ServiceRecordCopyWithImpl<$Res>
    implements _$ServiceRecordCopyWith<$Res> {
  __$ServiceRecordCopyWithImpl(this._self, this._then);

  final _ServiceRecord _self;
  final $Res Function(_ServiceRecord) _then;

/// Create a copy of ServiceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? amountPaid = null,Object? performedAt = null,Object? voidedAt = freezed,Object? voidReason = freezed,Object? vehicle = freezed,}) {
  return _then(_ServiceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as int,performedAt: null == performedAt ? _self.performedAt : performedAt // ignore: cast_nullable_to_non_nullable
as DateTime,voidedAt: freezed == voidedAt ? _self.voidedAt : voidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,voidReason: freezed == voidReason ? _self.voidReason : voidReason // ignore: cast_nullable_to_non_nullable
as String?,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle?,
  ));
}

/// Create a copy of ServiceRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleCopyWith<$Res>? get vehicle {
    if (_self.vehicle == null) {
    return null;
  }

  return $VehicleCopyWith<$Res>(_self.vehicle!, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}
}


/// @nodoc
mixin _$LoyaltyReward {

 String get id; RewardStatus get status; DateTime get earnedAt; DateTime? get redeemedAt;
/// Create a copy of LoyaltyReward
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoyaltyRewardCopyWith<LoyaltyReward> get copyWith => _$LoyaltyRewardCopyWithImpl<LoyaltyReward>(this as LoyaltyReward, _$identity);

  /// Serializes this LoyaltyReward to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoyaltyReward;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoyaltyReward&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.earnedAt, _this.earnedAt) || other.earnedAt == _this.earnedAt)&&(identical(other.redeemedAt, _this.redeemedAt) || other.redeemedAt == _this.redeemedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoyaltyReward;
  return Object.hash(runtimeType,_this.id,_this.status,_this.earnedAt,_this.redeemedAt);
}

@override
String toString() {
  final _this = this as LoyaltyReward;
  return 'LoyaltyReward(id: ${_this.id}, status: ${_this.status}, earnedAt: ${_this.earnedAt}, redeemedAt: ${_this.redeemedAt})';
}


}

/// @nodoc
abstract mixin class $LoyaltyRewardCopyWith<$Res>  {
  factory $LoyaltyRewardCopyWith(LoyaltyReward value, $Res Function(LoyaltyReward) _then) = _$LoyaltyRewardCopyWithImpl;
@useResult
$Res call({
 String id, RewardStatus status, DateTime earnedAt, DateTime? redeemedAt
});




}
/// @nodoc
class _$LoyaltyRewardCopyWithImpl<$Res>
    implements $LoyaltyRewardCopyWith<$Res> {
  _$LoyaltyRewardCopyWithImpl(this._self, this._then);

  final LoyaltyReward _self;
  final $Res Function(LoyaltyReward) _then;

/// Create a copy of LoyaltyReward
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? earnedAt = null,Object? redeemedAt = freezed,}) {
  return _then(LoyaltyReward(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RewardStatus,earnedAt: null == earnedAt ? _self.earnedAt : earnedAt // ignore: cast_nullable_to_non_nullable
as DateTime,redeemedAt: freezed == redeemedAt ? _self.redeemedAt : redeemedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoyaltyReward].
extension LoyaltyRewardPatterns on LoyaltyReward {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoyaltyReward value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoyaltyReward() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoyaltyReward value)  $default,){
final _that = this;
switch (_that) {
case _LoyaltyReward():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoyaltyReward value)?  $default,){
final _that = this;
switch (_that) {
case _LoyaltyReward() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  RewardStatus status,  DateTime earnedAt,  DateTime? redeemedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoyaltyReward() when $default != null:
return $default(_that.id,_that.status,_that.earnedAt,_that.redeemedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  RewardStatus status,  DateTime earnedAt,  DateTime? redeemedAt)  $default,) {final _that = this;
switch (_that) {
case _LoyaltyReward():
return $default(_that.id,_that.status,_that.earnedAt,_that.redeemedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  RewardStatus status,  DateTime earnedAt,  DateTime? redeemedAt)?  $default,) {final _that = this;
switch (_that) {
case _LoyaltyReward() when $default != null:
return $default(_that.id,_that.status,_that.earnedAt,_that.redeemedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoyaltyReward implements LoyaltyReward {
  const _LoyaltyReward({required this.id, required this.status, required this.earnedAt, this.redeemedAt});
  factory _LoyaltyReward.fromJson(Map<String, dynamic> json) => _$LoyaltyRewardFromJson(json);

@override final  String id;
@override final  RewardStatus status;
@override final  DateTime earnedAt;
@override final  DateTime? redeemedAt;

/// Create a copy of LoyaltyReward
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoyaltyRewardCopyWith<_LoyaltyReward> get copyWith => __$LoyaltyRewardCopyWithImpl<_LoyaltyReward>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoyaltyRewardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoyaltyReward&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.earnedAt, earnedAt) || other.earnedAt == earnedAt)&&(identical(other.redeemedAt, redeemedAt) || other.redeemedAt == redeemedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,earnedAt,redeemedAt);
}

@override
String toString() {
    return 'LoyaltyReward(id: $id, status: $status, earnedAt: $earnedAt, redeemedAt: $redeemedAt)';
}


}

/// @nodoc
abstract mixin class _$LoyaltyRewardCopyWith<$Res> implements $LoyaltyRewardCopyWith<$Res> {
  factory _$LoyaltyRewardCopyWith(_LoyaltyReward value, $Res Function(_LoyaltyReward) _then) = __$LoyaltyRewardCopyWithImpl;
@override @useResult
$Res call({
 String id, RewardStatus status, DateTime earnedAt, DateTime? redeemedAt
});




}
/// @nodoc
class __$LoyaltyRewardCopyWithImpl<$Res>
    implements _$LoyaltyRewardCopyWith<$Res> {
  __$LoyaltyRewardCopyWithImpl(this._self, this._then);

  final _LoyaltyReward _self;
  final $Res Function(_LoyaltyReward) _then;

/// Create a copy of LoyaltyReward
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? earnedAt = null,Object? redeemedAt = freezed,}) {
  return _then(_LoyaltyReward(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RewardStatus,earnedAt: null == earnedAt ? _self.earnedAt : earnedAt // ignore: cast_nullable_to_non_nullable
as DateTime,redeemedAt: freezed == redeemedAt ? _self.redeemedAt : redeemedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$LoyaltyStatus {

/// Paid oil changes since the last reward.
 int get punches; int get target; List<LoyaltyReward> get rewards;
/// Create a copy of LoyaltyStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoyaltyStatusCopyWith<LoyaltyStatus> get copyWith => _$LoyaltyStatusCopyWithImpl<LoyaltyStatus>(this as LoyaltyStatus, _$identity);

  /// Serializes this LoyaltyStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoyaltyStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoyaltyStatus&&(identical(other.punches, _this.punches) || other.punches == _this.punches)&&(identical(other.target, _this.target) || other.target == _this.target)&&const DeepCollectionEquality().equals(other.rewards, _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoyaltyStatus;
  return Object.hash(runtimeType,_this.punches,_this.target,const DeepCollectionEquality().hash(_this.rewards));
}

@override
String toString() {
  final _this = this as LoyaltyStatus;
  return 'LoyaltyStatus(punches: ${_this.punches}, target: ${_this.target}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $LoyaltyStatusCopyWith<$Res>  {
  factory $LoyaltyStatusCopyWith(LoyaltyStatus value, $Res Function(LoyaltyStatus) _then) = _$LoyaltyStatusCopyWithImpl;
@useResult
$Res call({
 int punches, int target, List<LoyaltyReward> rewards
});




}
/// @nodoc
class _$LoyaltyStatusCopyWithImpl<$Res>
    implements $LoyaltyStatusCopyWith<$Res> {
  _$LoyaltyStatusCopyWithImpl(this._self, this._then);

  final LoyaltyStatus _self;
  final $Res Function(LoyaltyStatus) _then;

/// Create a copy of LoyaltyStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? punches = null,Object? target = null,Object? rewards = null,}) {
  return _then(LoyaltyStatus(
punches: null == punches ? _self.punches : punches // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as List<LoyaltyReward>,
  ));
}

}


/// Adds pattern-matching-related methods to [LoyaltyStatus].
extension LoyaltyStatusPatterns on LoyaltyStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoyaltyStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoyaltyStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoyaltyStatus value)  $default,){
final _that = this;
switch (_that) {
case _LoyaltyStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoyaltyStatus value)?  $default,){
final _that = this;
switch (_that) {
case _LoyaltyStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int punches,  int target,  List<LoyaltyReward> rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoyaltyStatus() when $default != null:
return $default(_that.punches,_that.target,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int punches,  int target,  List<LoyaltyReward> rewards)  $default,) {final _that = this;
switch (_that) {
case _LoyaltyStatus():
return $default(_that.punches,_that.target,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int punches,  int target,  List<LoyaltyReward> rewards)?  $default,) {final _that = this;
switch (_that) {
case _LoyaltyStatus() when $default != null:
return $default(_that.punches,_that.target,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoyaltyStatus extends LoyaltyStatus {
  const _LoyaltyStatus({required this.punches, required this.target,  List<LoyaltyReward> rewards = const <LoyaltyReward>[]}): _rewards = rewards,super._();
  factory _LoyaltyStatus.fromJson(Map<String, dynamic> json) => _$LoyaltyStatusFromJson(json);

/// Paid oil changes since the last reward.
@override final  int punches;
@override final  int target;
 final  List<LoyaltyReward> _rewards;
@override@JsonKey() List<LoyaltyReward> get rewards {
  if (_rewards is EqualUnmodifiableListView) return _rewards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rewards);
}


/// Create a copy of LoyaltyStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoyaltyStatusCopyWith<_LoyaltyStatus> get copyWith => __$LoyaltyStatusCopyWithImpl<_LoyaltyStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoyaltyStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoyaltyStatus&&(identical(other.punches, punches) || other.punches == punches)&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other.rewards, _rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,punches,target,const DeepCollectionEquality().hash(_rewards));
}

@override
String toString() {
    return 'LoyaltyStatus(punches: $punches, target: $target, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$LoyaltyStatusCopyWith<$Res> implements $LoyaltyStatusCopyWith<$Res> {
  factory _$LoyaltyStatusCopyWith(_LoyaltyStatus value, $Res Function(_LoyaltyStatus) _then) = __$LoyaltyStatusCopyWithImpl;
@override @useResult
$Res call({
 int punches, int target, List<LoyaltyReward> rewards
});




}
/// @nodoc
class __$LoyaltyStatusCopyWithImpl<$Res>
    implements _$LoyaltyStatusCopyWith<$Res> {
  __$LoyaltyStatusCopyWithImpl(this._self, this._then);

  final _LoyaltyStatus _self;
  final $Res Function(_LoyaltyStatus) _then;

/// Create a copy of LoyaltyStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? punches = null,Object? target = null,Object? rewards = null,}) {
  return _then(_LoyaltyStatus(
punches: null == punches ? _self.punches : punches // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,rewards: null == rewards ? _self._rewards : rewards // ignore: cast_nullable_to_non_nullable
as List<LoyaltyReward>,
  ));
}


}

// dart format on
