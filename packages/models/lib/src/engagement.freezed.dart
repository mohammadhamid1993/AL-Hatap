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
mixin _$Comment {

 String get id;/// The comment this answers.
 String? get parentId;/// Null when the centre wrote it.
 String? get authorName; String? get avatarPath; bool get byStaff; bool get isMine; String get body; DateTime get createdAt;
/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentCopyWith<Comment> get copyWith => _$CommentCopyWithImpl<Comment>(this as Comment, _$identity);

  /// Serializes this Comment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Comment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Comment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.avatarPath, _this.avatarPath) || other.avatarPath == _this.avatarPath)&&(identical(other.byStaff, _this.byStaff) || other.byStaff == _this.byStaff)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Comment;
  return Object.hash(runtimeType,_this.id,_this.parentId,_this.authorName,_this.avatarPath,_this.byStaff,_this.isMine,_this.body,_this.createdAt);
}

@override
String toString() {
  final _this = this as Comment;
  return 'Comment(id: ${_this.id}, parentId: ${_this.parentId}, authorName: ${_this.authorName}, avatarPath: ${_this.avatarPath}, byStaff: ${_this.byStaff}, isMine: ${_this.isMine}, body: ${_this.body}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CommentCopyWith<$Res>  {
  factory $CommentCopyWith(Comment value, $Res Function(Comment) _then) = _$CommentCopyWithImpl;
@useResult
$Res call({
 String id, String? parentId, String? authorName, String? avatarPath, bool byStaff, bool isMine, String body, DateTime createdAt
});




}
/// @nodoc
class _$CommentCopyWithImpl<$Res>
    implements $CommentCopyWith<$Res> {
  _$CommentCopyWithImpl(this._self, this._then);

  final Comment _self;
  final $Res Function(Comment) _then;

/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? parentId = freezed,Object? authorName = freezed,Object? avatarPath = freezed,Object? byStaff = null,Object? isMine = null,Object? body = null,Object? createdAt = null,}) {
  return _then(Comment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,byStaff: null == byStaff ? _self.byStaff : byStaff // ignore: cast_nullable_to_non_nullable
as bool,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Comment].
extension CommentPatterns on Comment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Comment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Comment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Comment value)  $default,){
final _that = this;
switch (_that) {
case _Comment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Comment value)?  $default,){
final _that = this;
switch (_that) {
case _Comment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? parentId,  String? authorName,  String? avatarPath,  bool byStaff,  bool isMine,  String body,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Comment() when $default != null:
return $default(_that.id,_that.parentId,_that.authorName,_that.avatarPath,_that.byStaff,_that.isMine,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? parentId,  String? authorName,  String? avatarPath,  bool byStaff,  bool isMine,  String body,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Comment():
return $default(_that.id,_that.parentId,_that.authorName,_that.avatarPath,_that.byStaff,_that.isMine,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? parentId,  String? authorName,  String? avatarPath,  bool byStaff,  bool isMine,  String body,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Comment() when $default != null:
return $default(_that.id,_that.parentId,_that.authorName,_that.avatarPath,_that.byStaff,_that.isMine,_that.body,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Comment implements Comment {
  const _Comment({required this.id, this.parentId, this.authorName, this.avatarPath, this.byStaff = false, this.isMine = false, required this.body, required this.createdAt});
  factory _Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);

@override final  String id;
/// The comment this answers.
@override final  String? parentId;
/// Null when the centre wrote it.
@override final  String? authorName;
@override final  String? avatarPath;
@override@JsonKey() final  bool byStaff;
@override@JsonKey() final  bool isMine;
@override final  String body;
@override final  DateTime createdAt;

/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentCopyWith<_Comment> get copyWith => __$CommentCopyWithImpl<_Comment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Comment&&(identical(other.id, id) || other.id == id)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.byStaff, byStaff) || other.byStaff == byStaff)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,parentId,authorName,avatarPath,byStaff,isMine,body,createdAt);
}

@override
String toString() {
    return 'Comment(id: $id, parentId: $parentId, authorName: $authorName, avatarPath: $avatarPath, byStaff: $byStaff, isMine: $isMine, body: $body, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CommentCopyWith<$Res> implements $CommentCopyWith<$Res> {
  factory _$CommentCopyWith(_Comment value, $Res Function(_Comment) _then) = __$CommentCopyWithImpl;
@override @useResult
$Res call({
 String id, String? parentId, String? authorName, String? avatarPath, bool byStaff, bool isMine, String body, DateTime createdAt
});




}
/// @nodoc
class __$CommentCopyWithImpl<$Res>
    implements _$CommentCopyWith<$Res> {
  __$CommentCopyWithImpl(this._self, this._then);

  final _Comment _self;
  final $Res Function(_Comment) _then;

/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? parentId = freezed,Object? authorName = freezed,Object? avatarPath = freezed,Object? byStaff = null,Object? isMine = null,Object? body = null,Object? createdAt = null,}) {
  return _then(_Comment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,byStaff: null == byStaff ? _self.byStaff : byStaff // ignore: cast_nullable_to_non_nullable
as bool,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$PanelComment {

 String get id; String? get parentId; String? get productId; String? get serviceId; bool get byStaff; String get body; DateTime get createdAt;@JsonKey(name: 'profiles') Profile? get customer;@JsonKey(readValue: _subject) CommentSubject get subject;
/// Create a copy of PanelComment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PanelCommentCopyWith<PanelComment> get copyWith => _$PanelCommentCopyWithImpl<PanelComment>(this as PanelComment, _$identity);

  /// Serializes this PanelComment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PanelComment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PanelComment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&(identical(other.byStaff, _this.byStaff) || other.byStaff == _this.byStaff)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.customer, _this.customer) || other.customer == _this.customer)&&(identical(other.subject, _this.subject) || other.subject == _this.subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PanelComment;
  return Object.hash(runtimeType,_this.id,_this.parentId,_this.productId,_this.serviceId,_this.byStaff,_this.body,_this.createdAt,_this.customer,_this.subject);
}

@override
String toString() {
  final _this = this as PanelComment;
  return 'PanelComment(id: ${_this.id}, parentId: ${_this.parentId}, productId: ${_this.productId}, serviceId: ${_this.serviceId}, byStaff: ${_this.byStaff}, body: ${_this.body}, createdAt: ${_this.createdAt}, customer: ${_this.customer}, subject: ${_this.subject})';
}


}

/// @nodoc
abstract mixin class $PanelCommentCopyWith<$Res>  {
  factory $PanelCommentCopyWith(PanelComment value, $Res Function(PanelComment) _then) = _$PanelCommentCopyWithImpl;
@useResult
$Res call({
 String id, String? parentId, String? productId, String? serviceId, bool byStaff, String body, DateTime createdAt,@JsonKey(name: 'profiles') Profile? customer,@JsonKey(readValue: _subject) CommentSubject subject
});


$ProfileCopyWith<$Res>? get customer;$CommentSubjectCopyWith<$Res> get subject;

}
/// @nodoc
class _$PanelCommentCopyWithImpl<$Res>
    implements $PanelCommentCopyWith<$Res> {
  _$PanelCommentCopyWithImpl(this._self, this._then);

  final PanelComment _self;
  final $Res Function(PanelComment) _then;

/// Create a copy of PanelComment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? parentId = freezed,Object? productId = freezed,Object? serviceId = freezed,Object? byStaff = null,Object? body = null,Object? createdAt = null,Object? customer = freezed,Object? subject = null,}) {
  return _then(PanelComment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,byStaff: null == byStaff ? _self.byStaff : byStaff // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as CommentSubject,
  ));
}
/// Create a copy of PanelComment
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
}/// Create a copy of PanelComment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommentSubjectCopyWith<$Res> get subject {
  
  return $CommentSubjectCopyWith<$Res>(_self.subject, (value) {
    return _then(_self.copyWith(subject: value));
  });
}
}


/// Adds pattern-matching-related methods to [PanelComment].
extension PanelCommentPatterns on PanelComment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PanelComment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PanelComment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PanelComment value)  $default,){
final _that = this;
switch (_that) {
case _PanelComment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PanelComment value)?  $default,){
final _that = this;
switch (_that) {
case _PanelComment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? parentId,  String? productId,  String? serviceId,  bool byStaff,  String body,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(readValue: _subject)  CommentSubject subject)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PanelComment() when $default != null:
return $default(_that.id,_that.parentId,_that.productId,_that.serviceId,_that.byStaff,_that.body,_that.createdAt,_that.customer,_that.subject);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? parentId,  String? productId,  String? serviceId,  bool byStaff,  String body,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(readValue: _subject)  CommentSubject subject)  $default,) {final _that = this;
switch (_that) {
case _PanelComment():
return $default(_that.id,_that.parentId,_that.productId,_that.serviceId,_that.byStaff,_that.body,_that.createdAt,_that.customer,_that.subject);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? parentId,  String? productId,  String? serviceId,  bool byStaff,  String body,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(readValue: _subject)  CommentSubject subject)?  $default,) {final _that = this;
switch (_that) {
case _PanelComment() when $default != null:
return $default(_that.id,_that.parentId,_that.productId,_that.serviceId,_that.byStaff,_that.body,_that.createdAt,_that.customer,_that.subject);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PanelComment implements PanelComment {
  const _PanelComment({required this.id, this.parentId, this.productId, this.serviceId, this.byStaff = false, required this.body, required this.createdAt, @JsonKey(name: 'profiles') this.customer, @JsonKey(readValue: _subject) required this.subject});
  factory _PanelComment.fromJson(Map<String, dynamic> json) => _$PanelCommentFromJson(json);

@override final  String id;
@override final  String? parentId;
@override final  String? productId;
@override final  String? serviceId;
@override@JsonKey() final  bool byStaff;
@override final  String body;
@override final  DateTime createdAt;
@override@JsonKey(name: 'profiles') final  Profile? customer;
@override@JsonKey(readValue: _subject) final  CommentSubject subject;

/// Create a copy of PanelComment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PanelCommentCopyWith<_PanelComment> get copyWith => __$PanelCommentCopyWithImpl<_PanelComment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PanelCommentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PanelComment&&(identical(other.id, id) || other.id == id)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.byStaff, byStaff) || other.byStaff == byStaff)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.subject, subject) || other.subject == subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,parentId,productId,serviceId,byStaff,body,createdAt,customer,subject);
}

@override
String toString() {
    return 'PanelComment(id: $id, parentId: $parentId, productId: $productId, serviceId: $serviceId, byStaff: $byStaff, body: $body, createdAt: $createdAt, customer: $customer, subject: $subject)';
}


}

/// @nodoc
abstract mixin class _$PanelCommentCopyWith<$Res> implements $PanelCommentCopyWith<$Res> {
  factory _$PanelCommentCopyWith(_PanelComment value, $Res Function(_PanelComment) _then) = __$PanelCommentCopyWithImpl;
@override @useResult
$Res call({
 String id, String? parentId, String? productId, String? serviceId, bool byStaff, String body, DateTime createdAt,@JsonKey(name: 'profiles') Profile? customer,@JsonKey(readValue: _subject) CommentSubject subject
});


@override $ProfileCopyWith<$Res>? get customer;@override $CommentSubjectCopyWith<$Res> get subject;

}
/// @nodoc
class __$PanelCommentCopyWithImpl<$Res>
    implements _$PanelCommentCopyWith<$Res> {
  __$PanelCommentCopyWithImpl(this._self, this._then);

  final _PanelComment _self;
  final $Res Function(_PanelComment) _then;

/// Create a copy of PanelComment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? parentId = freezed,Object? productId = freezed,Object? serviceId = freezed,Object? byStaff = null,Object? body = null,Object? createdAt = null,Object? customer = freezed,Object? subject = null,}) {
  return _then(_PanelComment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,byStaff: null == byStaff ? _self.byStaff : byStaff // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as CommentSubject,
  ));
}

/// Create a copy of PanelComment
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
}/// Create a copy of PanelComment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommentSubjectCopyWith<$Res> get subject {
  
  return $CommentSubjectCopyWith<$Res>(_self.subject, (value) {
    return _then(_self.copyWith(subject: value));
  });
}
}


/// @nodoc
mixin _$CommentSubject {

 String get nameAr; String? get nameEn; bool get commentsOpen;
/// Create a copy of CommentSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentSubjectCopyWith<CommentSubject> get copyWith => _$CommentSubjectCopyWithImpl<CommentSubject>(this as CommentSubject, _$identity);

  /// Serializes this CommentSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommentSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentSubject&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.commentsOpen, _this.commentsOpen) || other.commentsOpen == _this.commentsOpen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommentSubject;
  return Object.hash(runtimeType,_this.nameAr,_this.nameEn,_this.commentsOpen);
}

@override
String toString() {
  final _this = this as CommentSubject;
  return 'CommentSubject(nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, commentsOpen: ${_this.commentsOpen})';
}


}

/// @nodoc
abstract mixin class $CommentSubjectCopyWith<$Res>  {
  factory $CommentSubjectCopyWith(CommentSubject value, $Res Function(CommentSubject) _then) = _$CommentSubjectCopyWithImpl;
@useResult
$Res call({
 String nameAr, String? nameEn, bool commentsOpen
});




}
/// @nodoc
class _$CommentSubjectCopyWithImpl<$Res>
    implements $CommentSubjectCopyWith<$Res> {
  _$CommentSubjectCopyWithImpl(this._self, this._then);

  final CommentSubject _self;
  final $Res Function(CommentSubject) _then;

/// Create a copy of CommentSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameAr = null,Object? nameEn = freezed,Object? commentsOpen = null,}) {
  return _then(CommentSubject(
nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,commentsOpen: null == commentsOpen ? _self.commentsOpen : commentsOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommentSubject].
extension CommentSubjectPatterns on CommentSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommentSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommentSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommentSubject value)  $default,){
final _that = this;
switch (_that) {
case _CommentSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommentSubject value)?  $default,){
final _that = this;
switch (_that) {
case _CommentSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nameAr,  String? nameEn,  bool commentsOpen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommentSubject() when $default != null:
return $default(_that.nameAr,_that.nameEn,_that.commentsOpen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nameAr,  String? nameEn,  bool commentsOpen)  $default,) {final _that = this;
switch (_that) {
case _CommentSubject():
return $default(_that.nameAr,_that.nameEn,_that.commentsOpen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nameAr,  String? nameEn,  bool commentsOpen)?  $default,) {final _that = this;
switch (_that) {
case _CommentSubject() when $default != null:
return $default(_that.nameAr,_that.nameEn,_that.commentsOpen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommentSubject implements CommentSubject {
  const _CommentSubject({required this.nameAr, this.nameEn, this.commentsOpen = true});
  factory _CommentSubject.fromJson(Map<String, dynamic> json) => _$CommentSubjectFromJson(json);

@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  bool commentsOpen;

/// Create a copy of CommentSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentSubjectCopyWith<_CommentSubject> get copyWith => __$CommentSubjectCopyWithImpl<_CommentSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommentSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentSubject&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.commentsOpen, commentsOpen) || other.commentsOpen == commentsOpen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nameAr,nameEn,commentsOpen);
}

@override
String toString() {
    return 'CommentSubject(nameAr: $nameAr, nameEn: $nameEn, commentsOpen: $commentsOpen)';
}


}

/// @nodoc
abstract mixin class _$CommentSubjectCopyWith<$Res> implements $CommentSubjectCopyWith<$Res> {
  factory _$CommentSubjectCopyWith(_CommentSubject value, $Res Function(_CommentSubject) _then) = __$CommentSubjectCopyWithImpl;
@override @useResult
$Res call({
 String nameAr, String? nameEn, bool commentsOpen
});




}
/// @nodoc
class __$CommentSubjectCopyWithImpl<$Res>
    implements _$CommentSubjectCopyWith<$Res> {
  __$CommentSubjectCopyWithImpl(this._self, this._then);

  final _CommentSubject _self;
  final $Res Function(_CommentSubject) _then;

/// Create a copy of CommentSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameAr = null,Object? nameEn = freezed,Object? commentsOpen = null,}) {
  return _then(_CommentSubject(
nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,commentsOpen: null == commentsOpen ? _self.commentsOpen : commentsOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PersonalCoupon {

 String get code; int? get amount; int? get percent; DateTime? get endsAt;
/// Create a copy of PersonalCoupon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalCouponCopyWith<PersonalCoupon> get copyWith => _$PersonalCouponCopyWithImpl<PersonalCoupon>(this as PersonalCoupon, _$identity);

  /// Serializes this PersonalCoupon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PersonalCoupon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalCoupon&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonalCoupon;
  return Object.hash(runtimeType,_this.code,_this.amount,_this.percent,_this.endsAt);
}

@override
String toString() {
  final _this = this as PersonalCoupon;
  return 'PersonalCoupon(code: ${_this.code}, amount: ${_this.amount}, percent: ${_this.percent}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $PersonalCouponCopyWith<$Res>  {
  factory $PersonalCouponCopyWith(PersonalCoupon value, $Res Function(PersonalCoupon) _then) = _$PersonalCouponCopyWithImpl;
@useResult
$Res call({
 String code, int? amount, int? percent, DateTime? endsAt
});




}
/// @nodoc
class _$PersonalCouponCopyWithImpl<$Res>
    implements $PersonalCouponCopyWith<$Res> {
  _$PersonalCouponCopyWithImpl(this._self, this._then);

  final PersonalCoupon _self;
  final $Res Function(PersonalCoupon) _then;

/// Create a copy of PersonalCoupon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? amount = freezed,Object? percent = freezed,Object? endsAt = freezed,}) {
  return _then(PersonalCoupon(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalCoupon].
extension PersonalCouponPatterns on PersonalCoupon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalCoupon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalCoupon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalCoupon value)  $default,){
final _that = this;
switch (_that) {
case _PersonalCoupon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalCoupon value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalCoupon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  int? amount,  int? percent,  DateTime? endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalCoupon() when $default != null:
return $default(_that.code,_that.amount,_that.percent,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  int? amount,  int? percent,  DateTime? endsAt)  $default,) {final _that = this;
switch (_that) {
case _PersonalCoupon():
return $default(_that.code,_that.amount,_that.percent,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  int? amount,  int? percent,  DateTime? endsAt)?  $default,) {final _that = this;
switch (_that) {
case _PersonalCoupon() when $default != null:
return $default(_that.code,_that.amount,_that.percent,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalCoupon implements PersonalCoupon {
  const _PersonalCoupon({required this.code, this.amount, this.percent, this.endsAt});
  factory _PersonalCoupon.fromJson(Map<String, dynamic> json) => _$PersonalCouponFromJson(json);

@override final  String code;
@override final  int? amount;
@override final  int? percent;
@override final  DateTime? endsAt;

/// Create a copy of PersonalCoupon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalCouponCopyWith<_PersonalCoupon> get copyWith => __$PersonalCouponCopyWithImpl<_PersonalCoupon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalCouponToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalCoupon&&(identical(other.code, code) || other.code == code)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,amount,percent,endsAt);
}

@override
String toString() {
    return 'PersonalCoupon(code: $code, amount: $amount, percent: $percent, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$PersonalCouponCopyWith<$Res> implements $PersonalCouponCopyWith<$Res> {
  factory _$PersonalCouponCopyWith(_PersonalCoupon value, $Res Function(_PersonalCoupon) _then) = __$PersonalCouponCopyWithImpl;
@override @useResult
$Res call({
 String code, int? amount, int? percent, DateTime? endsAt
});




}
/// @nodoc
class __$PersonalCouponCopyWithImpl<$Res>
    implements _$PersonalCouponCopyWith<$Res> {
  __$PersonalCouponCopyWithImpl(this._self, this._then);

  final _PersonalCoupon _self;
  final $Res Function(_PersonalCoupon) _then;

/// Create a copy of PersonalCoupon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? amount = freezed,Object? percent = freezed,Object? endsAt = freezed,}) {
  return _then(_PersonalCoupon(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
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
