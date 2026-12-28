// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engagement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OilReminder {

 String get id; String? get vehicleId; DateTime get changedOn; DateTime get dueOn; bool get isEnabled;/// Null when the change was recorded without a car.
@JsonKey(name: 'vehicles') Vehicle? get vehicle;
/// Create a copy of OilReminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OilReminderCopyWith<OilReminder> get copyWith => _$OilReminderCopyWithImpl<OilReminder>(this as OilReminder, _$identity);

  /// Serializes this OilReminder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OilReminder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OilReminder&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.vehicleId, _this.vehicleId) || other.vehicleId == _this.vehicleId)&&(identical(other.changedOn, _this.changedOn) || other.changedOn == _this.changedOn)&&(identical(other.dueOn, _this.dueOn) || other.dueOn == _this.dueOn)&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OilReminder;
  return Object.hash(runtimeType,_this.id,_this.vehicleId,_this.changedOn,_this.dueOn,_this.isEnabled,_this.vehicle);
}

@override
String toString() {
  final _this = this as OilReminder;
  return 'OilReminder(id: ${_this.id}, vehicleId: ${_this.vehicleId}, changedOn: ${_this.changedOn}, dueOn: ${_this.dueOn}, isEnabled: ${_this.isEnabled}, vehicle: ${_this.vehicle})';
}


}

/// @nodoc
abstract mixin class $OilReminderCopyWith<$Res>  {
  factory $OilReminderCopyWith(OilReminder value, $Res Function(OilReminder) _then) = _$OilReminderCopyWithImpl;
@useResult
$Res call({
 String id, String? vehicleId, DateTime changedOn, DateTime dueOn, bool isEnabled,@JsonKey(name: 'vehicles') Vehicle? vehicle
});


$VehicleCopyWith<$Res>? get vehicle;

}
/// @nodoc
class _$OilReminderCopyWithImpl<$Res>
    implements $OilReminderCopyWith<$Res> {
  _$OilReminderCopyWithImpl(this._self, this._then);

  final OilReminder _self;
  final $Res Function(OilReminder) _then;

/// Create a copy of OilReminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? vehicleId = freezed,Object? changedOn = null,Object? dueOn = null,Object? isEnabled = null,Object? vehicle = freezed,}) {
  return _then(OilReminder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as String?,changedOn: null == changedOn ? _self.changedOn : changedOn // ignore: cast_nullable_to_non_nullable
as DateTime,dueOn: null == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as DateTime,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle?,
  ));
}
/// Create a copy of OilReminder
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


/// Adds pattern-matching-related methods to [OilReminder].
extension OilReminderPatterns on OilReminder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OilReminder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OilReminder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OilReminder value)  $default,){
final _that = this;
switch (_that) {
case _OilReminder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OilReminder value)?  $default,){
final _that = this;
switch (_that) {
case _OilReminder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? vehicleId,  DateTime changedOn,  DateTime dueOn,  bool isEnabled, @JsonKey(name: 'vehicles')  Vehicle? vehicle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OilReminder() when $default != null:
return $default(_that.id,_that.vehicleId,_that.changedOn,_that.dueOn,_that.isEnabled,_that.vehicle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? vehicleId,  DateTime changedOn,  DateTime dueOn,  bool isEnabled, @JsonKey(name: 'vehicles')  Vehicle? vehicle)  $default,) {final _that = this;
switch (_that) {
case _OilReminder():
return $default(_that.id,_that.vehicleId,_that.changedOn,_that.dueOn,_that.isEnabled,_that.vehicle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? vehicleId,  DateTime changedOn,  DateTime dueOn,  bool isEnabled, @JsonKey(name: 'vehicles')  Vehicle? vehicle)?  $default,) {final _that = this;
switch (_that) {
case _OilReminder() when $default != null:
return $default(_that.id,_that.vehicleId,_that.changedOn,_that.dueOn,_that.isEnabled,_that.vehicle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OilReminder extends OilReminder {
  const _OilReminder({required this.id, this.vehicleId, required this.changedOn, required this.dueOn, required this.isEnabled, @JsonKey(name: 'vehicles') this.vehicle}): super._();
  factory _OilReminder.fromJson(Map<String, dynamic> json) => _$OilReminderFromJson(json);

@override final  String id;
@override final  String? vehicleId;
@override final  DateTime changedOn;
@override final  DateTime dueOn;
@override final  bool isEnabled;
/// Null when the change was recorded without a car.
@override@JsonKey(name: 'vehicles') final  Vehicle? vehicle;

/// Create a copy of OilReminder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OilReminderCopyWith<_OilReminder> get copyWith => __$OilReminderCopyWithImpl<_OilReminder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OilReminderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OilReminder&&(identical(other.id, id) || other.id == id)&&(identical(other.vehicleId, vehicleId) || other.vehicleId == vehicleId)&&(identical(other.changedOn, changedOn) || other.changedOn == changedOn)&&(identical(other.dueOn, dueOn) || other.dueOn == dueOn)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,vehicleId,changedOn,dueOn,isEnabled,vehicle);
}

@override
String toString() {
    return 'OilReminder(id: $id, vehicleId: $vehicleId, changedOn: $changedOn, dueOn: $dueOn, isEnabled: $isEnabled, vehicle: $vehicle)';
}


}

/// @nodoc
abstract mixin class _$OilReminderCopyWith<$Res> implements $OilReminderCopyWith<$Res> {
  factory _$OilReminderCopyWith(_OilReminder value, $Res Function(_OilReminder) _then) = __$OilReminderCopyWithImpl;
@override @useResult
$Res call({
 String id, String? vehicleId, DateTime changedOn, DateTime dueOn, bool isEnabled,@JsonKey(name: 'vehicles') Vehicle? vehicle
});


@override $VehicleCopyWith<$Res>? get vehicle;

}
/// @nodoc
class __$OilReminderCopyWithImpl<$Res>
    implements _$OilReminderCopyWith<$Res> {
  __$OilReminderCopyWithImpl(this._self, this._then);

  final _OilReminder _self;
  final $Res Function(_OilReminder) _then;

/// Create a copy of OilReminder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? vehicleId = freezed,Object? changedOn = null,Object? dueOn = null,Object? isEnabled = null,Object? vehicle = freezed,}) {
  return _then(_OilReminder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as String?,changedOn: null == changedOn ? _self.changedOn : changedOn // ignore: cast_nullable_to_non_nullable
as DateTime,dueOn: null == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as DateTime,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle?,
  ));
}

/// Create a copy of OilReminder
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
mixin _$Review {

 String get id; String? get bookingId; String? get orderId; int get rating; String? get comment; DateTime get createdAt;/// Loaded for the panel only.
@JsonKey(name: 'profiles') Profile? get customer;
/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewCopyWith<Review> get copyWith => _$ReviewCopyWithImpl<Review>(this as Review, _$identity);

  /// Serializes this Review to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Review;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Review&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.customer, _this.customer) || other.customer == _this.customer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Review;
  return Object.hash(runtimeType,_this.id,_this.bookingId,_this.orderId,_this.rating,_this.comment,_this.createdAt,_this.customer);
}

@override
String toString() {
  final _this = this as Review;
  return 'Review(id: ${_this.id}, bookingId: ${_this.bookingId}, orderId: ${_this.orderId}, rating: ${_this.rating}, comment: ${_this.comment}, createdAt: ${_this.createdAt}, customer: ${_this.customer})';
}


}

/// @nodoc
abstract mixin class $ReviewCopyWith<$Res>  {
  factory $ReviewCopyWith(Review value, $Res Function(Review) _then) = _$ReviewCopyWithImpl;
@useResult
$Res call({
 String id, String? bookingId, String? orderId, int rating, String? comment, DateTime createdAt,@JsonKey(name: 'profiles') Profile? customer
});


$ProfileCopyWith<$Res>? get customer;

}
/// @nodoc
class _$ReviewCopyWithImpl<$Res>
    implements $ReviewCopyWith<$Res> {
  _$ReviewCopyWithImpl(this._self, this._then);

  final Review _self;
  final $Res Function(Review) _then;

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = freezed,Object? orderId = freezed,Object? rating = null,Object? comment = freezed,Object? createdAt = null,Object? customer = freezed,}) {
  return _then(Review(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}
/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [Review].
extension ReviewPatterns on Review {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Review value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Review() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Review value)  $default,){
final _that = this;
switch (_that) {
case _Review():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Review value)?  $default,){
final _that = this;
switch (_that) {
case _Review() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? bookingId,  String? orderId,  int rating,  String? comment,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Review() when $default != null:
return $default(_that.id,_that.bookingId,_that.orderId,_that.rating,_that.comment,_that.createdAt,_that.customer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? bookingId,  String? orderId,  int rating,  String? comment,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer)  $default,) {final _that = this;
switch (_that) {
case _Review():
return $default(_that.id,_that.bookingId,_that.orderId,_that.rating,_that.comment,_that.createdAt,_that.customer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? bookingId,  String? orderId,  int rating,  String? comment,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer)?  $default,) {final _that = this;
switch (_that) {
case _Review() when $default != null:
return $default(_that.id,_that.bookingId,_that.orderId,_that.rating,_that.comment,_that.createdAt,_that.customer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Review implements Review {
  const _Review({required this.id, this.bookingId, this.orderId, required this.rating, this.comment, required this.createdAt, @JsonKey(name: 'profiles') this.customer});
  factory _Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);

@override final  String id;
@override final  String? bookingId;
@override final  String? orderId;
@override final  int rating;
@override final  String? comment;
@override final  DateTime createdAt;
/// Loaded for the panel only.
@override@JsonKey(name: 'profiles') final  Profile? customer;

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewCopyWith<_Review> get copyWith => __$ReviewCopyWithImpl<_Review>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Review&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,bookingId,orderId,rating,comment,createdAt,customer);
}

@override
String toString() {
    return 'Review(id: $id, bookingId: $bookingId, orderId: $orderId, rating: $rating, comment: $comment, createdAt: $createdAt, customer: $customer)';
}


}

/// @nodoc
abstract mixin class _$ReviewCopyWith<$Res> implements $ReviewCopyWith<$Res> {
  factory _$ReviewCopyWith(_Review value, $Res Function(_Review) _then) = __$ReviewCopyWithImpl;
@override @useResult
$Res call({
 String id, String? bookingId, String? orderId, int rating, String? comment, DateTime createdAt,@JsonKey(name: 'profiles') Profile? customer
});


@override $ProfileCopyWith<$Res>? get customer;

}
/// @nodoc
class __$ReviewCopyWithImpl<$Res>
    implements _$ReviewCopyWith<$Res> {
  __$ReviewCopyWithImpl(this._self, this._then);

  final _Review _self;
  final $Res Function(_Review) _then;

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = freezed,Object? orderId = freezed,Object? rating = null,Object? comment = freezed,Object? createdAt = null,Object? customer = freezed,}) {
  return _then(_Review(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// @nodoc
mixin _$Coupon {

 String get id; String get code; int? get percent; int? get amount;/// The most a percentage takes off.
 int? get maxDiscount; int get minSubtotal; DateTime get startsAt; DateTime? get endsAt;/// Null means without a limit.
 int? get maxUses; int get maxUsesPerCustomer; bool get isActive;/// Orders that use it now. Read only.
@JsonKey(includeToJson: false) int get uses;
/// Create a copy of Coupon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CouponCopyWith<Coupon> get copyWith => _$CouponCopyWithImpl<Coupon>(this as Coupon, _$identity);

  /// Serializes this Coupon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Coupon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Coupon&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.maxDiscount, _this.maxDiscount) || other.maxDiscount == _this.maxDiscount)&&(identical(other.minSubtotal, _this.minSubtotal) || other.minSubtotal == _this.minSubtotal)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.maxUses, _this.maxUses) || other.maxUses == _this.maxUses)&&(identical(other.maxUsesPerCustomer, _this.maxUsesPerCustomer) || other.maxUsesPerCustomer == _this.maxUsesPerCustomer)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.uses, _this.uses) || other.uses == _this.uses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Coupon;
  return Object.hash(runtimeType,_this.id,_this.code,_this.percent,_this.amount,_this.maxDiscount,_this.minSubtotal,_this.startsAt,_this.endsAt,_this.maxUses,_this.maxUsesPerCustomer,_this.isActive,_this.uses);
}

@override
String toString() {
  final _this = this as Coupon;
  return 'Coupon(id: ${_this.id}, code: ${_this.code}, percent: ${_this.percent}, amount: ${_this.amount}, maxDiscount: ${_this.maxDiscount}, minSubtotal: ${_this.minSubtotal}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, maxUses: ${_this.maxUses}, maxUsesPerCustomer: ${_this.maxUsesPerCustomer}, isActive: ${_this.isActive}, uses: ${_this.uses})';
}


}

/// @nodoc
abstract mixin class $CouponCopyWith<$Res>  {
  factory $CouponCopyWith(Coupon value, $Res Function(Coupon) _then) = _$CouponCopyWithImpl;
@useResult
$Res call({
 String id, String code, int? percent, int? amount, int? maxDiscount, int minSubtotal, DateTime startsAt, DateTime? endsAt, int? maxUses, int maxUsesPerCustomer, bool isActive,@JsonKey(includeToJson: false) int uses
});




}
/// @nodoc
class _$CouponCopyWithImpl<$Res>
    implements $CouponCopyWith<$Res> {
  _$CouponCopyWithImpl(this._self, this._then);

  final Coupon _self;
  final $Res Function(Coupon) _then;

/// Create a copy of Coupon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? percent = freezed,Object? amount = freezed,Object? maxDiscount = freezed,Object? minSubtotal = null,Object? startsAt = null,Object? endsAt = freezed,Object? maxUses = freezed,Object? maxUsesPerCustomer = null,Object? isActive = null,Object? uses = null,}) {
  return _then(Coupon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,maxDiscount: freezed == maxDiscount ? _self.maxDiscount : maxDiscount // ignore: cast_nullable_to_non_nullable
as int?,minSubtotal: null == minSubtotal ? _self.minSubtotal : minSubtotal // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,maxUses: freezed == maxUses ? _self.maxUses : maxUses // ignore: cast_nullable_to_non_nullable
as int?,maxUsesPerCustomer: null == maxUsesPerCustomer ? _self.maxUsesPerCustomer : maxUsesPerCustomer // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,uses: null == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Coupon].
extension CouponPatterns on Coupon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Coupon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Coupon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Coupon value)  $default,){
final _that = this;
switch (_that) {
case _Coupon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Coupon value)?  $default,){
final _that = this;
switch (_that) {
case _Coupon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  int? percent,  int? amount,  int? maxDiscount,  int minSubtotal,  DateTime startsAt,  DateTime? endsAt,  int? maxUses,  int maxUsesPerCustomer,  bool isActive, @JsonKey(includeToJson: false)  int uses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Coupon() when $default != null:
return $default(_that.id,_that.code,_that.percent,_that.amount,_that.maxDiscount,_that.minSubtotal,_that.startsAt,_that.endsAt,_that.maxUses,_that.maxUsesPerCustomer,_that.isActive,_that.uses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  int? percent,  int? amount,  int? maxDiscount,  int minSubtotal,  DateTime startsAt,  DateTime? endsAt,  int? maxUses,  int maxUsesPerCustomer,  bool isActive, @JsonKey(includeToJson: false)  int uses)  $default,) {final _that = this;
switch (_that) {
case _Coupon():
return $default(_that.id,_that.code,_that.percent,_that.amount,_that.maxDiscount,_that.minSubtotal,_that.startsAt,_that.endsAt,_that.maxUses,_that.maxUsesPerCustomer,_that.isActive,_that.uses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  int? percent,  int? amount,  int? maxDiscount,  int minSubtotal,  DateTime startsAt,  DateTime? endsAt,  int? maxUses,  int maxUsesPerCustomer,  bool isActive, @JsonKey(includeToJson: false)  int uses)?  $default,) {final _that = this;
switch (_that) {
case _Coupon() when $default != null:
return $default(_that.id,_that.code,_that.percent,_that.amount,_that.maxDiscount,_that.minSubtotal,_that.startsAt,_that.endsAt,_that.maxUses,_that.maxUsesPerCustomer,_that.isActive,_that.uses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Coupon implements Coupon {
  const _Coupon({required this.id, required this.code, this.percent, this.amount, this.maxDiscount, this.minSubtotal = 0, required this.startsAt, this.endsAt, this.maxUses, this.maxUsesPerCustomer = 1, this.isActive = true, @JsonKey(includeToJson: false) this.uses = 0});
  factory _Coupon.fromJson(Map<String, dynamic> json) => _$CouponFromJson(json);

@override final  String id;
@override final  String code;
@override final  int? percent;
@override final  int? amount;
/// The most a percentage takes off.
@override final  int? maxDiscount;
@override@JsonKey() final  int minSubtotal;
@override final  DateTime startsAt;
@override final  DateTime? endsAt;
/// Null means without a limit.
@override final  int? maxUses;
@override@JsonKey() final  int maxUsesPerCustomer;
@override@JsonKey() final  bool isActive;
/// Orders that use it now. Read only.
@override@JsonKey(includeToJson: false) final  int uses;

/// Create a copy of Coupon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CouponCopyWith<_Coupon> get copyWith => __$CouponCopyWithImpl<_Coupon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CouponToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Coupon&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.maxDiscount, maxDiscount) || other.maxDiscount == maxDiscount)&&(identical(other.minSubtotal, minSubtotal) || other.minSubtotal == minSubtotal)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.maxUses, maxUses) || other.maxUses == maxUses)&&(identical(other.maxUsesPerCustomer, maxUsesPerCustomer) || other.maxUsesPerCustomer == maxUsesPerCustomer)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.uses, uses) || other.uses == uses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,percent,amount,maxDiscount,minSubtotal,startsAt,endsAt,maxUses,maxUsesPerCustomer,isActive,uses);
}

@override
String toString() {
    return 'Coupon(id: $id, code: $code, percent: $percent, amount: $amount, maxDiscount: $maxDiscount, minSubtotal: $minSubtotal, startsAt: $startsAt, endsAt: $endsAt, maxUses: $maxUses, maxUsesPerCustomer: $maxUsesPerCustomer, isActive: $isActive, uses: $uses)';
}


}

/// @nodoc
abstract mixin class _$CouponCopyWith<$Res> implements $CouponCopyWith<$Res> {
  factory _$CouponCopyWith(_Coupon value, $Res Function(_Coupon) _then) = __$CouponCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, int? percent, int? amount, int? maxDiscount, int minSubtotal, DateTime startsAt, DateTime? endsAt, int? maxUses, int maxUsesPerCustomer, bool isActive,@JsonKey(includeToJson: false) int uses
});




}
/// @nodoc
class __$CouponCopyWithImpl<$Res>
    implements _$CouponCopyWith<$Res> {
  __$CouponCopyWithImpl(this._self, this._then);

  final _Coupon _self;
  final $Res Function(_Coupon) _then;

/// Create a copy of Coupon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? percent = freezed,Object? amount = freezed,Object? maxDiscount = freezed,Object? minSubtotal = null,Object? startsAt = null,Object? endsAt = freezed,Object? maxUses = freezed,Object? maxUsesPerCustomer = null,Object? isActive = null,Object? uses = null,}) {
  return _then(_Coupon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,maxDiscount: freezed == maxDiscount ? _self.maxDiscount : maxDiscount // ignore: cast_nullable_to_non_nullable
as int?,minSubtotal: null == minSubtotal ? _self.minSubtotal : minSubtotal // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,maxUses: freezed == maxUses ? _self.maxUses : maxUses // ignore: cast_nullable_to_non_nullable
as int?,maxUsesPerCustomer: null == maxUsesPerCustomer ? _self.maxUsesPerCustomer : maxUsesPerCustomer // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,uses: null == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
