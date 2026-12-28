// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'people.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Profile {

 String get id;/// Null for customers without an account.
 String? get userId;/// Null once the account is deleted.
 String? get fullName; String? get phone; bool get marketingOptIn; bool get isBlocked;/// In the public `avatars` bucket.
 String? get avatarPath;/// What friends enter to say who invited them.
 String? get referralCode;/// Days on which work was done.
 int get visits; DateTime get createdAt;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);

  /// Serializes this Profile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Profile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.marketingOptIn, _this.marketingOptIn) || other.marketingOptIn == _this.marketingOptIn)&&(identical(other.isBlocked, _this.isBlocked) || other.isBlocked == _this.isBlocked)&&(identical(other.avatarPath, _this.avatarPath) || other.avatarPath == _this.avatarPath)&&(identical(other.referralCode, _this.referralCode) || other.referralCode == _this.referralCode)&&(identical(other.visits, _this.visits) || other.visits == _this.visits)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Profile;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.fullName,_this.phone,_this.marketingOptIn,_this.isBlocked,_this.avatarPath,_this.referralCode,_this.visits,_this.createdAt);
}

@override
String toString() {
  final _this = this as Profile;
  return 'Profile(id: ${_this.id}, userId: ${_this.userId}, fullName: ${_this.fullName}, phone: ${_this.phone}, marketingOptIn: ${_this.marketingOptIn}, isBlocked: ${_this.isBlocked}, avatarPath: ${_this.avatarPath}, referralCode: ${_this.referralCode}, visits: ${_this.visits}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
 String id, String? userId, String? fullName, String? phone, bool marketingOptIn, bool isBlocked, String? avatarPath, String? referralCode, int visits, DateTime createdAt
});




}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = freezed,Object? fullName = freezed,Object? phone = freezed,Object? marketingOptIn = null,Object? isBlocked = null,Object? avatarPath = freezed,Object? referralCode = freezed,Object? visits = null,Object? createdAt = null,}) {
  return _then(Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,marketingOptIn: null == marketingOptIn ? _self.marketingOptIn : marketingOptIn // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,referralCode: freezed == referralCode ? _self.referralCode : referralCode // ignore: cast_nullable_to_non_nullable
as String?,visits: null == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? userId,  String? fullName,  String? phone,  bool marketingOptIn,  bool isBlocked,  String? avatarPath,  String? referralCode,  int visits,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.userId,_that.fullName,_that.phone,_that.marketingOptIn,_that.isBlocked,_that.avatarPath,_that.referralCode,_that.visits,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? userId,  String? fullName,  String? phone,  bool marketingOptIn,  bool isBlocked,  String? avatarPath,  String? referralCode,  int visits,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.id,_that.userId,_that.fullName,_that.phone,_that.marketingOptIn,_that.isBlocked,_that.avatarPath,_that.referralCode,_that.visits,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? userId,  String? fullName,  String? phone,  bool marketingOptIn,  bool isBlocked,  String? avatarPath,  String? referralCode,  int visits,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.userId,_that.fullName,_that.phone,_that.marketingOptIn,_that.isBlocked,_that.avatarPath,_that.referralCode,_that.visits,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Profile implements Profile {
  const _Profile({required this.id, this.userId, this.fullName, this.phone, this.marketingOptIn = false, this.isBlocked = false, this.avatarPath, this.referralCode, this.visits = 0, required this.createdAt});
  factory _Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

@override final  String id;
/// Null for customers without an account.
@override final  String? userId;
/// Null once the account is deleted.
@override final  String? fullName;
@override final  String? phone;
@override@JsonKey() final  bool marketingOptIn;
@override@JsonKey() final  bool isBlocked;
/// In the public `avatars` bucket.
@override final  String? avatarPath;
/// What friends enter to say who invited them.
@override final  String? referralCode;
/// Days on which work was done.
@override@JsonKey() final  int visits;
@override final  DateTime createdAt;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.marketingOptIn, marketingOptIn) || other.marketingOptIn == marketingOptIn)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.referralCode, referralCode) || other.referralCode == referralCode)&&(identical(other.visits, visits) || other.visits == visits)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,fullName,phone,marketingOptIn,isBlocked,avatarPath,referralCode,visits,createdAt);
}

@override
String toString() {
    return 'Profile(id: $id, userId: $userId, fullName: $fullName, phone: $phone, marketingOptIn: $marketingOptIn, isBlocked: $isBlocked, avatarPath: $avatarPath, referralCode: $referralCode, visits: $visits, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String? userId, String? fullName, String? phone, bool marketingOptIn, bool isBlocked, String? avatarPath, String? referralCode, int visits, DateTime createdAt
});




}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = freezed,Object? fullName = freezed,Object? phone = freezed,Object? marketingOptIn = null,Object? isBlocked = null,Object? avatarPath = freezed,Object? referralCode = freezed,Object? visits = null,Object? createdAt = null,}) {
  return _then(_Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,marketingOptIn: null == marketingOptIn ? _self.marketingOptIn : marketingOptIn // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,referralCode: freezed == referralCode ? _self.referralCode : referralCode // ignore: cast_nullable_to_non_nullable
as String?,visits: null == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$VehicleMake {

 String get id; String get nameEn; String get nameAr;
/// Create a copy of VehicleMake
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleMakeCopyWith<VehicleMake> get copyWith => _$VehicleMakeCopyWithImpl<VehicleMake>(this as VehicleMake, _$identity);

  /// Serializes this VehicleMake to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VehicleMake;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleMake&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleMake;
  return Object.hash(runtimeType,_this.id,_this.nameEn,_this.nameAr);
}

@override
String toString() {
  final _this = this as VehicleMake;
  return 'VehicleMake(id: ${_this.id}, nameEn: ${_this.nameEn}, nameAr: ${_this.nameAr})';
}


}

/// @nodoc
abstract mixin class $VehicleMakeCopyWith<$Res>  {
  factory $VehicleMakeCopyWith(VehicleMake value, $Res Function(VehicleMake) _then) = _$VehicleMakeCopyWithImpl;
@useResult
$Res call({
 String id, String nameEn, String nameAr
});




}
/// @nodoc
class _$VehicleMakeCopyWithImpl<$Res>
    implements $VehicleMakeCopyWith<$Res> {
  _$VehicleMakeCopyWithImpl(this._self, this._then);

  final VehicleMake _self;
  final $Res Function(VehicleMake) _then;

/// Create a copy of VehicleMake
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameEn = null,Object? nameAr = null,}) {
  return _then(VehicleMake(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VehicleMake].
extension VehicleMakePatterns on VehicleMake {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleMake value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleMake() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleMake value)  $default,){
final _that = this;
switch (_that) {
case _VehicleMake():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleMake value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleMake() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleMake() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameAr);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameAr)  $default,) {final _that = this;
switch (_that) {
case _VehicleMake():
return $default(_that.id,_that.nameEn,_that.nameAr);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameEn,  String nameAr)?  $default,) {final _that = this;
switch (_that) {
case _VehicleMake() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameAr);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VehicleMake implements VehicleMake {
  const _VehicleMake({required this.id, required this.nameEn, required this.nameAr});
  factory _VehicleMake.fromJson(Map<String, dynamic> json) => _$VehicleMakeFromJson(json);

@override final  String id;
@override final  String nameEn;
@override final  String nameAr;

/// Create a copy of VehicleMake
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleMakeCopyWith<_VehicleMake> get copyWith => __$VehicleMakeCopyWithImpl<_VehicleMake>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleMakeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleMake&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameEn,nameAr);
}

@override
String toString() {
    return 'VehicleMake(id: $id, nameEn: $nameEn, nameAr: $nameAr)';
}


}

/// @nodoc
abstract mixin class _$VehicleMakeCopyWith<$Res> implements $VehicleMakeCopyWith<$Res> {
  factory _$VehicleMakeCopyWith(_VehicleMake value, $Res Function(_VehicleMake) _then) = __$VehicleMakeCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameEn, String nameAr
});




}
/// @nodoc
class __$VehicleMakeCopyWithImpl<$Res>
    implements _$VehicleMakeCopyWith<$Res> {
  __$VehicleMakeCopyWithImpl(this._self, this._then);

  final _VehicleMake _self;
  final $Res Function(_VehicleMake) _then;

/// Create a copy of VehicleMake
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameEn = null,Object? nameAr = null,}) {
  return _then(_VehicleMake(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$VehicleModel {

 String get id; String get makeId; String get nameEn; String get nameAr;
/// Create a copy of VehicleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleModelCopyWith<VehicleModel> get copyWith => _$VehicleModelCopyWithImpl<VehicleModel>(this as VehicleModel, _$identity);

  /// Serializes this VehicleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VehicleModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.makeId, _this.makeId) || other.makeId == _this.makeId)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleModel;
  return Object.hash(runtimeType,_this.id,_this.makeId,_this.nameEn,_this.nameAr);
}

@override
String toString() {
  final _this = this as VehicleModel;
  return 'VehicleModel(id: ${_this.id}, makeId: ${_this.makeId}, nameEn: ${_this.nameEn}, nameAr: ${_this.nameAr})';
}


}

/// @nodoc
abstract mixin class $VehicleModelCopyWith<$Res>  {
  factory $VehicleModelCopyWith(VehicleModel value, $Res Function(VehicleModel) _then) = _$VehicleModelCopyWithImpl;
@useResult
$Res call({
 String id, String makeId, String nameEn, String nameAr
});




}
/// @nodoc
class _$VehicleModelCopyWithImpl<$Res>
    implements $VehicleModelCopyWith<$Res> {
  _$VehicleModelCopyWithImpl(this._self, this._then);

  final VehicleModel _self;
  final $Res Function(VehicleModel) _then;

/// Create a copy of VehicleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? makeId = null,Object? nameEn = null,Object? nameAr = null,}) {
  return _then(VehicleModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,makeId: null == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VehicleModel].
extension VehicleModelPatterns on VehicleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleModel value)  $default,){
final _that = this;
switch (_that) {
case _VehicleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleModel value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String makeId,  String nameEn,  String nameAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleModel() when $default != null:
return $default(_that.id,_that.makeId,_that.nameEn,_that.nameAr);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String makeId,  String nameEn,  String nameAr)  $default,) {final _that = this;
switch (_that) {
case _VehicleModel():
return $default(_that.id,_that.makeId,_that.nameEn,_that.nameAr);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String makeId,  String nameEn,  String nameAr)?  $default,) {final _that = this;
switch (_that) {
case _VehicleModel() when $default != null:
return $default(_that.id,_that.makeId,_that.nameEn,_that.nameAr);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VehicleModel implements VehicleModel {
  const _VehicleModel({required this.id, required this.makeId, required this.nameEn, required this.nameAr});
  factory _VehicleModel.fromJson(Map<String, dynamic> json) => _$VehicleModelFromJson(json);

@override final  String id;
@override final  String makeId;
@override final  String nameEn;
@override final  String nameAr;

/// Create a copy of VehicleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleModelCopyWith<_VehicleModel> get copyWith => __$VehicleModelCopyWithImpl<_VehicleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleModel&&(identical(other.id, id) || other.id == id)&&(identical(other.makeId, makeId) || other.makeId == makeId)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,makeId,nameEn,nameAr);
}

@override
String toString() {
    return 'VehicleModel(id: $id, makeId: $makeId, nameEn: $nameEn, nameAr: $nameAr)';
}


}

/// @nodoc
abstract mixin class _$VehicleModelCopyWith<$Res> implements $VehicleModelCopyWith<$Res> {
  factory _$VehicleModelCopyWith(_VehicleModel value, $Res Function(_VehicleModel) _then) = __$VehicleModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String makeId, String nameEn, String nameAr
});




}
/// @nodoc
class __$VehicleModelCopyWithImpl<$Res>
    implements _$VehicleModelCopyWith<$Res> {
  __$VehicleModelCopyWithImpl(this._self, this._then);

  final _VehicleModel _self;
  final $Res Function(_VehicleModel) _then;

/// Create a copy of VehicleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? makeId = null,Object? nameEn = null,Object? nameAr = null,}) {
  return _then(_VehicleModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,makeId: null == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Vehicle {

 String get id; String? get makeId; String? get modelId; String? get otherMake; String? get otherModel; int get year; String get plateNumber; String? get imagePath;@JsonKey(name: 'vehicle_makes') VehicleMake? get make;@JsonKey(name: 'vehicle_models') VehicleModel? get model;
/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleCopyWith<Vehicle> get copyWith => _$VehicleCopyWithImpl<Vehicle>(this as Vehicle, _$identity);

  /// Serializes this Vehicle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Vehicle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Vehicle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.makeId, _this.makeId) || other.makeId == _this.makeId)&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.otherMake, _this.otherMake) || other.otherMake == _this.otherMake)&&(identical(other.otherModel, _this.otherModel) || other.otherModel == _this.otherModel)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.plateNumber, _this.plateNumber) || other.plateNumber == _this.plateNumber)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&(identical(other.make, _this.make) || other.make == _this.make)&&(identical(other.model, _this.model) || other.model == _this.model));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Vehicle;
  return Object.hash(runtimeType,_this.id,_this.makeId,_this.modelId,_this.otherMake,_this.otherModel,_this.year,_this.plateNumber,_this.imagePath,_this.make,_this.model);
}

@override
String toString() {
  final _this = this as Vehicle;
  return 'Vehicle(id: ${_this.id}, makeId: ${_this.makeId}, modelId: ${_this.modelId}, otherMake: ${_this.otherMake}, otherModel: ${_this.otherModel}, year: ${_this.year}, plateNumber: ${_this.plateNumber}, imagePath: ${_this.imagePath}, make: ${_this.make}, model: ${_this.model})';
}


}

/// @nodoc
abstract mixin class $VehicleCopyWith<$Res>  {
  factory $VehicleCopyWith(Vehicle value, $Res Function(Vehicle) _then) = _$VehicleCopyWithImpl;
@useResult
$Res call({
 String id, String? makeId, String? modelId, String? otherMake, String? otherModel, int year, String plateNumber, String? imagePath,@JsonKey(name: 'vehicle_makes') VehicleMake? make,@JsonKey(name: 'vehicle_models') VehicleModel? model
});


$VehicleMakeCopyWith<$Res>? get make;$VehicleModelCopyWith<$Res>? get model;

}
/// @nodoc
class _$VehicleCopyWithImpl<$Res>
    implements $VehicleCopyWith<$Res> {
  _$VehicleCopyWithImpl(this._self, this._then);

  final Vehicle _self;
  final $Res Function(Vehicle) _then;

/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? makeId = freezed,Object? modelId = freezed,Object? otherMake = freezed,Object? otherModel = freezed,Object? year = null,Object? plateNumber = null,Object? imagePath = freezed,Object? make = freezed,Object? model = freezed,}) {
  return _then(Vehicle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,makeId: freezed == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String?,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,otherMake: freezed == otherMake ? _self.otherMake : otherMake // ignore: cast_nullable_to_non_nullable
as String?,otherModel: freezed == otherModel ? _self.otherModel : otherModel // ignore: cast_nullable_to_non_nullable
as String?,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,make: freezed == make ? _self.make : make // ignore: cast_nullable_to_non_nullable
as VehicleMake?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as VehicleModel?,
  ));
}
/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleMakeCopyWith<$Res>? get make {
    if (_self.make == null) {
    return null;
  }

  return $VehicleMakeCopyWith<$Res>(_self.make!, (value) {
    return _then(_self.copyWith(make: value));
  });
}/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleModelCopyWith<$Res>? get model {
    if (_self.model == null) {
    return null;
  }

  return $VehicleModelCopyWith<$Res>(_self.model!, (value) {
    return _then(_self.copyWith(model: value));
  });
}
}


/// Adds pattern-matching-related methods to [Vehicle].
extension VehiclePatterns on Vehicle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Vehicle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Vehicle value)  $default,){
final _that = this;
switch (_that) {
case _Vehicle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Vehicle value)?  $default,){
final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? makeId,  String? modelId,  String? otherMake,  String? otherModel,  int year,  String plateNumber,  String? imagePath, @JsonKey(name: 'vehicle_makes')  VehicleMake? make, @JsonKey(name: 'vehicle_models')  VehicleModel? model)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
return $default(_that.id,_that.makeId,_that.modelId,_that.otherMake,_that.otherModel,_that.year,_that.plateNumber,_that.imagePath,_that.make,_that.model);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? makeId,  String? modelId,  String? otherMake,  String? otherModel,  int year,  String plateNumber,  String? imagePath, @JsonKey(name: 'vehicle_makes')  VehicleMake? make, @JsonKey(name: 'vehicle_models')  VehicleModel? model)  $default,) {final _that = this;
switch (_that) {
case _Vehicle():
return $default(_that.id,_that.makeId,_that.modelId,_that.otherMake,_that.otherModel,_that.year,_that.plateNumber,_that.imagePath,_that.make,_that.model);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? makeId,  String? modelId,  String? otherMake,  String? otherModel,  int year,  String plateNumber,  String? imagePath, @JsonKey(name: 'vehicle_makes')  VehicleMake? make, @JsonKey(name: 'vehicle_models')  VehicleModel? model)?  $default,) {final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
return $default(_that.id,_that.makeId,_that.modelId,_that.otherMake,_that.otherModel,_that.year,_that.plateNumber,_that.imagePath,_that.make,_that.model);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Vehicle implements Vehicle {
  const _Vehicle({required this.id, this.makeId, this.modelId, this.otherMake, this.otherModel, required this.year, required this.plateNumber, this.imagePath, @JsonKey(name: 'vehicle_makes') this.make, @JsonKey(name: 'vehicle_models') this.model});
  factory _Vehicle.fromJson(Map<String, dynamic> json) => _$VehicleFromJson(json);

@override final  String id;
@override final  String? makeId;
@override final  String? modelId;
@override final  String? otherMake;
@override final  String? otherModel;
@override final  int year;
@override final  String plateNumber;
@override final  String? imagePath;
@override@JsonKey(name: 'vehicle_makes') final  VehicleMake? make;
@override@JsonKey(name: 'vehicle_models') final  VehicleModel? model;

/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleCopyWith<_Vehicle> get copyWith => __$VehicleCopyWithImpl<_Vehicle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Vehicle&&(identical(other.id, id) || other.id == id)&&(identical(other.makeId, makeId) || other.makeId == makeId)&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.otherMake, otherMake) || other.otherMake == otherMake)&&(identical(other.otherModel, otherModel) || other.otherModel == otherModel)&&(identical(other.year, year) || other.year == year)&&(identical(other.plateNumber, plateNumber) || other.plateNumber == plateNumber)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.make, make) || other.make == make)&&(identical(other.model, model) || other.model == model));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,makeId,modelId,otherMake,otherModel,year,plateNumber,imagePath,make,model);
}

@override
String toString() {
    return 'Vehicle(id: $id, makeId: $makeId, modelId: $modelId, otherMake: $otherMake, otherModel: $otherModel, year: $year, plateNumber: $plateNumber, imagePath: $imagePath, make: $make, model: $model)';
}


}

/// @nodoc
abstract mixin class _$VehicleCopyWith<$Res> implements $VehicleCopyWith<$Res> {
  factory _$VehicleCopyWith(_Vehicle value, $Res Function(_Vehicle) _then) = __$VehicleCopyWithImpl;
@override @useResult
$Res call({
 String id, String? makeId, String? modelId, String? otherMake, String? otherModel, int year, String plateNumber, String? imagePath,@JsonKey(name: 'vehicle_makes') VehicleMake? make,@JsonKey(name: 'vehicle_models') VehicleModel? model
});


@override $VehicleMakeCopyWith<$Res>? get make;@override $VehicleModelCopyWith<$Res>? get model;

}
/// @nodoc
class __$VehicleCopyWithImpl<$Res>
    implements _$VehicleCopyWith<$Res> {
  __$VehicleCopyWithImpl(this._self, this._then);

  final _Vehicle _self;
  final $Res Function(_Vehicle) _then;

/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? makeId = freezed,Object? modelId = freezed,Object? otherMake = freezed,Object? otherModel = freezed,Object? year = null,Object? plateNumber = null,Object? imagePath = freezed,Object? make = freezed,Object? model = freezed,}) {
  return _then(_Vehicle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,makeId: freezed == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String?,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,otherMake: freezed == otherMake ? _self.otherMake : otherMake // ignore: cast_nullable_to_non_nullable
as String?,otherModel: freezed == otherModel ? _self.otherModel : otherModel // ignore: cast_nullable_to_non_nullable
as String?,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,make: freezed == make ? _self.make : make // ignore: cast_nullable_to_non_nullable
as VehicleMake?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as VehicleModel?,
  ));
}

/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleMakeCopyWith<$Res>? get make {
    if (_self.make == null) {
    return null;
  }

  return $VehicleMakeCopyWith<$Res>(_self.make!, (value) {
    return _then(_self.copyWith(make: value));
  });
}/// Create a copy of Vehicle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleModelCopyWith<$Res>? get model {
    if (_self.model == null) {
    return null;
  }

  return $VehicleModelCopyWith<$Res>(_self.model!, (value) {
    return _then(_self.copyWith(model: value));
  });
}
}


/// @nodoc
mixin _$VehicleDraft {

 String? get makeId; String? get modelId; String? get otherMake; String? get otherModel; int get year; String get plateNumber; String? get imagePath;
/// Create a copy of VehicleDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleDraftCopyWith<VehicleDraft> get copyWith => _$VehicleDraftCopyWithImpl<VehicleDraft>(this as VehicleDraft, _$identity);

  /// Serializes this VehicleDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VehicleDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleDraft&&(identical(other.makeId, _this.makeId) || other.makeId == _this.makeId)&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.otherMake, _this.otherMake) || other.otherMake == _this.otherMake)&&(identical(other.otherModel, _this.otherModel) || other.otherModel == _this.otherModel)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.plateNumber, _this.plateNumber) || other.plateNumber == _this.plateNumber)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleDraft;
  return Object.hash(runtimeType,_this.makeId,_this.modelId,_this.otherMake,_this.otherModel,_this.year,_this.plateNumber,_this.imagePath);
}

@override
String toString() {
  final _this = this as VehicleDraft;
  return 'VehicleDraft(makeId: ${_this.makeId}, modelId: ${_this.modelId}, otherMake: ${_this.otherMake}, otherModel: ${_this.otherModel}, year: ${_this.year}, plateNumber: ${_this.plateNumber}, imagePath: ${_this.imagePath})';
}


}

/// @nodoc
abstract mixin class $VehicleDraftCopyWith<$Res>  {
  factory $VehicleDraftCopyWith(VehicleDraft value, $Res Function(VehicleDraft) _then) = _$VehicleDraftCopyWithImpl;
@useResult
$Res call({
 String? makeId, String? modelId, String? otherMake, String? otherModel, int year, String plateNumber, String? imagePath
});




}
/// @nodoc
class _$VehicleDraftCopyWithImpl<$Res>
    implements $VehicleDraftCopyWith<$Res> {
  _$VehicleDraftCopyWithImpl(this._self, this._then);

  final VehicleDraft _self;
  final $Res Function(VehicleDraft) _then;

/// Create a copy of VehicleDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? makeId = freezed,Object? modelId = freezed,Object? otherMake = freezed,Object? otherModel = freezed,Object? year = null,Object? plateNumber = null,Object? imagePath = freezed,}) {
  return _then(VehicleDraft(
makeId: freezed == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String?,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,otherMake: freezed == otherMake ? _self.otherMake : otherMake // ignore: cast_nullable_to_non_nullable
as String?,otherModel: freezed == otherModel ? _self.otherModel : otherModel // ignore: cast_nullable_to_non_nullable
as String?,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VehicleDraft].
extension VehicleDraftPatterns on VehicleDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleDraft value)  $default,){
final _that = this;
switch (_that) {
case _VehicleDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleDraft value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? makeId,  String? modelId,  String? otherMake,  String? otherModel,  int year,  String plateNumber,  String? imagePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleDraft() when $default != null:
return $default(_that.makeId,_that.modelId,_that.otherMake,_that.otherModel,_that.year,_that.plateNumber,_that.imagePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? makeId,  String? modelId,  String? otherMake,  String? otherModel,  int year,  String plateNumber,  String? imagePath)  $default,) {final _that = this;
switch (_that) {
case _VehicleDraft():
return $default(_that.makeId,_that.modelId,_that.otherMake,_that.otherModel,_that.year,_that.plateNumber,_that.imagePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? makeId,  String? modelId,  String? otherMake,  String? otherModel,  int year,  String plateNumber,  String? imagePath)?  $default,) {final _that = this;
switch (_that) {
case _VehicleDraft() when $default != null:
return $default(_that.makeId,_that.modelId,_that.otherMake,_that.otherModel,_that.year,_that.plateNumber,_that.imagePath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VehicleDraft implements VehicleDraft {
  const _VehicleDraft({this.makeId, this.modelId, this.otherMake, this.otherModel, required this.year, required this.plateNumber, this.imagePath});
  factory _VehicleDraft.fromJson(Map<String, dynamic> json) => _$VehicleDraftFromJson(json);

@override final  String? makeId;
@override final  String? modelId;
@override final  String? otherMake;
@override final  String? otherModel;
@override final  int year;
@override final  String plateNumber;
@override final  String? imagePath;

/// Create a copy of VehicleDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleDraftCopyWith<_VehicleDraft> get copyWith => __$VehicleDraftCopyWithImpl<_VehicleDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleDraft&&(identical(other.makeId, makeId) || other.makeId == makeId)&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.otherMake, otherMake) || other.otherMake == otherMake)&&(identical(other.otherModel, otherModel) || other.otherModel == otherModel)&&(identical(other.year, year) || other.year == year)&&(identical(other.plateNumber, plateNumber) || other.plateNumber == plateNumber)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,makeId,modelId,otherMake,otherModel,year,plateNumber,imagePath);
}

@override
String toString() {
    return 'VehicleDraft(makeId: $makeId, modelId: $modelId, otherMake: $otherMake, otherModel: $otherModel, year: $year, plateNumber: $plateNumber, imagePath: $imagePath)';
}


}

/// @nodoc
abstract mixin class _$VehicleDraftCopyWith<$Res> implements $VehicleDraftCopyWith<$Res> {
  factory _$VehicleDraftCopyWith(_VehicleDraft value, $Res Function(_VehicleDraft) _then) = __$VehicleDraftCopyWithImpl;
@override @useResult
$Res call({
 String? makeId, String? modelId, String? otherMake, String? otherModel, int year, String plateNumber, String? imagePath
});




}
/// @nodoc
class __$VehicleDraftCopyWithImpl<$Res>
    implements _$VehicleDraftCopyWith<$Res> {
  __$VehicleDraftCopyWithImpl(this._self, this._then);

  final _VehicleDraft _self;
  final $Res Function(_VehicleDraft) _then;

/// Create a copy of VehicleDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? makeId = freezed,Object? modelId = freezed,Object? otherMake = freezed,Object? otherModel = freezed,Object? year = null,Object? plateNumber = null,Object? imagePath = freezed,}) {
  return _then(_VehicleDraft(
makeId: freezed == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String?,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,otherMake: freezed == otherMake ? _self.otherMake : otherMake // ignore: cast_nullable_to_non_nullable
as String?,otherModel: freezed == otherModel ? _self.otherModel : otherModel // ignore: cast_nullable_to_non_nullable
as String?,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
