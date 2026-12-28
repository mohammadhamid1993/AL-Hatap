// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookedService {

 String get id; String get serviceId; String get nameAr; String? get nameEn; int get price; bool get priceIsStarting; int get durationMinutes; bool get countsForLoyalty;/// Null once the service is gone.
@JsonKey(readValue: _picture, includeToJson: false) String? get imagePath;
/// Create a copy of BookedService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookedServiceCopyWith<BookedService> get copyWith => _$BookedServiceCopyWithImpl<BookedService>(this as BookedService, _$identity);

  /// Serializes this BookedService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookedService;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookedService&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.priceIsStarting, _this.priceIsStarting) || other.priceIsStarting == _this.priceIsStarting)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.countsForLoyalty, _this.countsForLoyalty) || other.countsForLoyalty == _this.countsForLoyalty)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookedService;
  return Object.hash(runtimeType,_this.id,_this.serviceId,_this.nameAr,_this.nameEn,_this.price,_this.priceIsStarting,_this.durationMinutes,_this.countsForLoyalty,_this.imagePath);
}

@override
String toString() {
  final _this = this as BookedService;
  return 'BookedService(id: ${_this.id}, serviceId: ${_this.serviceId}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, price: ${_this.price}, priceIsStarting: ${_this.priceIsStarting}, durationMinutes: ${_this.durationMinutes}, countsForLoyalty: ${_this.countsForLoyalty}, imagePath: ${_this.imagePath})';
}


}

/// @nodoc
abstract mixin class $BookedServiceCopyWith<$Res>  {
  factory $BookedServiceCopyWith(BookedService value, $Res Function(BookedService) _then) = _$BookedServiceCopyWithImpl;
@useResult
$Res call({
 String id, String serviceId, String nameAr, String? nameEn, int price, bool priceIsStarting, int durationMinutes, bool countsForLoyalty,@JsonKey(readValue: _picture, includeToJson: false) String? imagePath
});




}
/// @nodoc
class _$BookedServiceCopyWithImpl<$Res>
    implements $BookedServiceCopyWith<$Res> {
  _$BookedServiceCopyWithImpl(this._self, this._then);

  final BookedService _self;
  final $Res Function(BookedService) _then;

/// Create a copy of BookedService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? serviceId = null,Object? nameAr = null,Object? nameEn = freezed,Object? price = null,Object? priceIsStarting = null,Object? durationMinutes = null,Object? countsForLoyalty = null,Object? imagePath = freezed,}) {
  return _then(BookedService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,priceIsStarting: null == priceIsStarting ? _self.priceIsStarting : priceIsStarting // ignore: cast_nullable_to_non_nullable
as bool,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,countsForLoyalty: null == countsForLoyalty ? _self.countsForLoyalty : countsForLoyalty // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookedService].
extension BookedServicePatterns on BookedService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookedService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookedService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookedService value)  $default,){
final _that = this;
switch (_that) {
case _BookedService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookedService value)?  $default,){
final _that = this;
switch (_that) {
case _BookedService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String serviceId,  String nameAr,  String? nameEn,  int price,  bool priceIsStarting,  int durationMinutes,  bool countsForLoyalty, @JsonKey(readValue: _picture, includeToJson: false)  String? imagePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookedService() when $default != null:
return $default(_that.id,_that.serviceId,_that.nameAr,_that.nameEn,_that.price,_that.priceIsStarting,_that.durationMinutes,_that.countsForLoyalty,_that.imagePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String serviceId,  String nameAr,  String? nameEn,  int price,  bool priceIsStarting,  int durationMinutes,  bool countsForLoyalty, @JsonKey(readValue: _picture, includeToJson: false)  String? imagePath)  $default,) {final _that = this;
switch (_that) {
case _BookedService():
return $default(_that.id,_that.serviceId,_that.nameAr,_that.nameEn,_that.price,_that.priceIsStarting,_that.durationMinutes,_that.countsForLoyalty,_that.imagePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String serviceId,  String nameAr,  String? nameEn,  int price,  bool priceIsStarting,  int durationMinutes,  bool countsForLoyalty, @JsonKey(readValue: _picture, includeToJson: false)  String? imagePath)?  $default,) {final _that = this;
switch (_that) {
case _BookedService() when $default != null:
return $default(_that.id,_that.serviceId,_that.nameAr,_that.nameEn,_that.price,_that.priceIsStarting,_that.durationMinutes,_that.countsForLoyalty,_that.imagePath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookedService implements BookedService {
  const _BookedService({required this.id, required this.serviceId, required this.nameAr, this.nameEn, required this.price, this.priceIsStarting = false, required this.durationMinutes, this.countsForLoyalty = false, @JsonKey(readValue: _picture, includeToJson: false) this.imagePath});
  factory _BookedService.fromJson(Map<String, dynamic> json) => _$BookedServiceFromJson(json);

@override final  String id;
@override final  String serviceId;
@override final  String nameAr;
@override final  String? nameEn;
@override final  int price;
@override@JsonKey() final  bool priceIsStarting;
@override final  int durationMinutes;
@override@JsonKey() final  bool countsForLoyalty;
/// Null once the service is gone.
@override@JsonKey(readValue: _picture, includeToJson: false) final  String? imagePath;

/// Create a copy of BookedService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookedServiceCopyWith<_BookedService> get copyWith => __$BookedServiceCopyWithImpl<_BookedService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookedServiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookedService&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.price, price) || other.price == price)&&(identical(other.priceIsStarting, priceIsStarting) || other.priceIsStarting == priceIsStarting)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.countsForLoyalty, countsForLoyalty) || other.countsForLoyalty == countsForLoyalty)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,serviceId,nameAr,nameEn,price,priceIsStarting,durationMinutes,countsForLoyalty,imagePath);
}

@override
String toString() {
    return 'BookedService(id: $id, serviceId: $serviceId, nameAr: $nameAr, nameEn: $nameEn, price: $price, priceIsStarting: $priceIsStarting, durationMinutes: $durationMinutes, countsForLoyalty: $countsForLoyalty, imagePath: $imagePath)';
}


}

/// @nodoc
abstract mixin class _$BookedServiceCopyWith<$Res> implements $BookedServiceCopyWith<$Res> {
  factory _$BookedServiceCopyWith(_BookedService value, $Res Function(_BookedService) _then) = __$BookedServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String serviceId, String nameAr, String? nameEn, int price, bool priceIsStarting, int durationMinutes, bool countsForLoyalty,@JsonKey(readValue: _picture, includeToJson: false) String? imagePath
});




}
/// @nodoc
class __$BookedServiceCopyWithImpl<$Res>
    implements _$BookedServiceCopyWith<$Res> {
  __$BookedServiceCopyWithImpl(this._self, this._then);

  final _BookedService _self;
  final $Res Function(_BookedService) _then;

/// Create a copy of BookedService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? serviceId = null,Object? nameAr = null,Object? nameEn = freezed,Object? price = null,Object? priceIsStarting = null,Object? durationMinutes = null,Object? countsForLoyalty = null,Object? imagePath = freezed,}) {
  return _then(_BookedService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,priceIsStarting: null == priceIsStarting ? _self.priceIsStarting : priceIsStarting // ignore: cast_nullable_to_non_nullable
as bool,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,countsForLoyalty: null == countsForLoyalty ? _self.countsForLoyalty : countsForLoyalty // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BookingEvent {

 BookingStatus get status; String? get note; DateTime get createdAt;
/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingEventCopyWith<BookingEvent> get copyWith => _$BookingEventCopyWithImpl<BookingEvent>(this as BookingEvent, _$identity);

  /// Serializes this BookingEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingEvent&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingEvent;
  return Object.hash(runtimeType,_this.status,_this.note,_this.createdAt);
}

@override
String toString() {
  final _this = this as BookingEvent;
  return 'BookingEvent(status: ${_this.status}, note: ${_this.note}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $BookingEventCopyWith<$Res>  {
  factory $BookingEventCopyWith(BookingEvent value, $Res Function(BookingEvent) _then) = _$BookingEventCopyWithImpl;
@useResult
$Res call({
 BookingStatus status, String? note, DateTime createdAt
});




}
/// @nodoc
class _$BookingEventCopyWithImpl<$Res>
    implements $BookingEventCopyWith<$Res> {
  _$BookingEventCopyWithImpl(this._self, this._then);

  final BookingEvent _self;
  final $Res Function(BookingEvent) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(BookingEvent(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingEvent].
extension BookingEventPatterns on BookingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingEvent value)  $default,){
final _that = this;
switch (_that) {
case _BookingEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingEvent value)?  $default,){
final _that = this;
switch (_that) {
case _BookingEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingStatus status,  String? note,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingEvent() when $default != null:
return $default(_that.status,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingStatus status,  String? note,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BookingEvent():
return $default(_that.status,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingStatus status,  String? note,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingEvent() when $default != null:
return $default(_that.status,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingEvent implements BookingEvent {
  const _BookingEvent({required this.status, this.note, required this.createdAt});
  factory _BookingEvent.fromJson(Map<String, dynamic> json) => _$BookingEventFromJson(json);

@override final  BookingStatus status;
@override final  String? note;
@override final  DateTime createdAt;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingEventCopyWith<_BookingEvent> get copyWith => __$BookingEventCopyWithImpl<_BookingEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingEvent&&(identical(other.status, status) || other.status == status)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,note,createdAt);
}

@override
String toString() {
    return 'BookingEvent(status: $status, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BookingEventCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$BookingEventCopyWith(_BookingEvent value, $Res Function(_BookingEvent) _then) = __$BookingEventCopyWithImpl;
@override @useResult
$Res call({
 BookingStatus status, String? note, DateTime createdAt
});




}
/// @nodoc
class __$BookingEventCopyWithImpl<$Res>
    implements _$BookingEventCopyWith<$Res> {
  __$BookingEventCopyWithImpl(this._self, this._then);

  final _BookingEvent _self;
  final $Res Function(_BookingEvent) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_BookingEvent(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$BookingExtra {

 String get id; String get name; String? get note; int get price; ExtraStatus get status; DateTime get createdAt;
/// Create a copy of BookingExtra
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingExtraCopyWith<BookingExtra> get copyWith => _$BookingExtraCopyWithImpl<BookingExtra>(this as BookingExtra, _$identity);

  /// Serializes this BookingExtra to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingExtra;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingExtra&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingExtra;
  return Object.hash(runtimeType,_this.id,_this.name,_this.note,_this.price,_this.status,_this.createdAt);
}

@override
String toString() {
  final _this = this as BookingExtra;
  return 'BookingExtra(id: ${_this.id}, name: ${_this.name}, note: ${_this.note}, price: ${_this.price}, status: ${_this.status}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $BookingExtraCopyWith<$Res>  {
  factory $BookingExtraCopyWith(BookingExtra value, $Res Function(BookingExtra) _then) = _$BookingExtraCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? note, int price, ExtraStatus status, DateTime createdAt
});




}
/// @nodoc
class _$BookingExtraCopyWithImpl<$Res>
    implements $BookingExtraCopyWith<$Res> {
  _$BookingExtraCopyWithImpl(this._self, this._then);

  final BookingExtra _self;
  final $Res Function(BookingExtra) _then;

/// Create a copy of BookingExtra
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? note = freezed,Object? price = null,Object? status = null,Object? createdAt = null,}) {
  return _then(BookingExtra(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExtraStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingExtra].
extension BookingExtraPatterns on BookingExtra {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingExtra value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingExtra() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingExtra value)  $default,){
final _that = this;
switch (_that) {
case _BookingExtra():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingExtra value)?  $default,){
final _that = this;
switch (_that) {
case _BookingExtra() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? note,  int price,  ExtraStatus status,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingExtra() when $default != null:
return $default(_that.id,_that.name,_that.note,_that.price,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? note,  int price,  ExtraStatus status,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BookingExtra():
return $default(_that.id,_that.name,_that.note,_that.price,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? note,  int price,  ExtraStatus status,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingExtra() when $default != null:
return $default(_that.id,_that.name,_that.note,_that.price,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingExtra implements BookingExtra {
  const _BookingExtra({required this.id, required this.name, this.note, required this.price, required this.status, required this.createdAt});
  factory _BookingExtra.fromJson(Map<String, dynamic> json) => _$BookingExtraFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? note;
@override final  int price;
@override final  ExtraStatus status;
@override final  DateTime createdAt;

/// Create a copy of BookingExtra
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingExtraCopyWith<_BookingExtra> get copyWith => __$BookingExtraCopyWithImpl<_BookingExtra>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingExtraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingExtra&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.note, note) || other.note == note)&&(identical(other.price, price) || other.price == price)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,note,price,status,createdAt);
}

@override
String toString() {
    return 'BookingExtra(id: $id, name: $name, note: $note, price: $price, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BookingExtraCopyWith<$Res> implements $BookingExtraCopyWith<$Res> {
  factory _$BookingExtraCopyWith(_BookingExtra value, $Res Function(_BookingExtra) _then) = __$BookingExtraCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? note, int price, ExtraStatus status, DateTime createdAt
});




}
/// @nodoc
class __$BookingExtraCopyWithImpl<$Res>
    implements _$BookingExtraCopyWith<$Res> {
  __$BookingExtraCopyWithImpl(this._self, this._then);

  final _BookingExtra _self;
  final $Res Function(_BookingExtra) _then;

/// Create a copy of BookingExtra
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? note = freezed,Object? price = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_BookingExtra(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExtraStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$Booking {

 String get id; int get bookingNumber; DateTime get startsAt; DateTime get endsAt; BookingStatus get status; bool get useReward; String? get customerNote; String? get cancelReason;@JsonKey(name: 'vehicles') Vehicle? get vehicle;/// Loaded for the panel only.
@JsonKey(name: 'profiles') Profile? get customer;@JsonKey(name: 'booking_services') List<BookedService> get services;@JsonKey(name: 'booking_status_history') List<BookingEvent> get history;@JsonKey(name: 'booking_extras') List<BookingExtra> get extras;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);

  /// Serializes this Booking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Booking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bookingNumber, _this.bookingNumber) || other.bookingNumber == _this.bookingNumber)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.useReward, _this.useReward) || other.useReward == _this.useReward)&&(identical(other.customerNote, _this.customerNote) || other.customerNote == _this.customerNote)&&(identical(other.cancelReason, _this.cancelReason) || other.cancelReason == _this.cancelReason)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle)&&(identical(other.customer, _this.customer) || other.customer == _this.customer)&&const DeepCollectionEquality().equals(other.services, _this.services)&&const DeepCollectionEquality().equals(other.history, _this.history)&&const DeepCollectionEquality().equals(other.extras, _this.extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Booking;
  return Object.hash(runtimeType,_this.id,_this.bookingNumber,_this.startsAt,_this.endsAt,_this.status,_this.useReward,_this.customerNote,_this.cancelReason,_this.vehicle,_this.customer,const DeepCollectionEquality().hash(_this.services),const DeepCollectionEquality().hash(_this.history),const DeepCollectionEquality().hash(_this.extras));
}

@override
String toString() {
  final _this = this as Booking;
  return 'Booking(id: ${_this.id}, bookingNumber: ${_this.bookingNumber}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, status: ${_this.status}, useReward: ${_this.useReward}, customerNote: ${_this.customerNote}, cancelReason: ${_this.cancelReason}, vehicle: ${_this.vehicle}, customer: ${_this.customer}, services: ${_this.services}, history: ${_this.history}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 String id, int bookingNumber, DateTime startsAt, DateTime endsAt, BookingStatus status, bool useReward, String? customerNote, String? cancelReason,@JsonKey(name: 'vehicles') Vehicle? vehicle,@JsonKey(name: 'profiles') Profile? customer,@JsonKey(name: 'booking_services') List<BookedService> services,@JsonKey(name: 'booking_status_history') List<BookingEvent> history,@JsonKey(name: 'booking_extras') List<BookingExtra> extras
});


$VehicleCopyWith<$Res>? get vehicle;$ProfileCopyWith<$Res>? get customer;

}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingNumber = null,Object? startsAt = null,Object? endsAt = null,Object? status = null,Object? useReward = null,Object? customerNote = freezed,Object? cancelReason = freezed,Object? vehicle = freezed,Object? customer = freezed,Object? services = null,Object? history = null,Object? extras = null,}) {
  return _then(Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingNumber: null == bookingNumber ? _self.bookingNumber : bookingNumber // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,useReward: null == useReward ? _self.useReward : useReward // ignore: cast_nullable_to_non_nullable
as bool,customerNote: freezed == customerNote ? _self.customerNote : customerNote // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<BookedService>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<BookingEvent>,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as List<BookingExtra>,
  ));
}
/// Create a copy of Booking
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
}/// Create a copy of Booking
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


/// Adds pattern-matching-related methods to [Booking].
extension BookingPatterns on Booking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Booking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Booking value)  $default,){
final _that = this;
switch (_that) {
case _Booking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Booking value)?  $default,){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int bookingNumber,  DateTime startsAt,  DateTime endsAt,  BookingStatus status,  bool useReward,  String? customerNote,  String? cancelReason, @JsonKey(name: 'vehicles')  Vehicle? vehicle, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(name: 'booking_services')  List<BookedService> services, @JsonKey(name: 'booking_status_history')  List<BookingEvent> history, @JsonKey(name: 'booking_extras')  List<BookingExtra> extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.bookingNumber,_that.startsAt,_that.endsAt,_that.status,_that.useReward,_that.customerNote,_that.cancelReason,_that.vehicle,_that.customer,_that.services,_that.history,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int bookingNumber,  DateTime startsAt,  DateTime endsAt,  BookingStatus status,  bool useReward,  String? customerNote,  String? cancelReason, @JsonKey(name: 'vehicles')  Vehicle? vehicle, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(name: 'booking_services')  List<BookedService> services, @JsonKey(name: 'booking_status_history')  List<BookingEvent> history, @JsonKey(name: 'booking_extras')  List<BookingExtra> extras)  $default,) {final _that = this;
switch (_that) {
case _Booking():
return $default(_that.id,_that.bookingNumber,_that.startsAt,_that.endsAt,_that.status,_that.useReward,_that.customerNote,_that.cancelReason,_that.vehicle,_that.customer,_that.services,_that.history,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int bookingNumber,  DateTime startsAt,  DateTime endsAt,  BookingStatus status,  bool useReward,  String? customerNote,  String? cancelReason, @JsonKey(name: 'vehicles')  Vehicle? vehicle, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(name: 'booking_services')  List<BookedService> services, @JsonKey(name: 'booking_status_history')  List<BookingEvent> history, @JsonKey(name: 'booking_extras')  List<BookingExtra> extras)?  $default,) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.bookingNumber,_that.startsAt,_that.endsAt,_that.status,_that.useReward,_that.customerNote,_that.cancelReason,_that.vehicle,_that.customer,_that.services,_that.history,_that.extras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Booking implements Booking {
  const _Booking({required this.id, required this.bookingNumber, required this.startsAt, required this.endsAt, required this.status, this.useReward = false, this.customerNote, this.cancelReason, @JsonKey(name: 'vehicles') this.vehicle, @JsonKey(name: 'profiles') this.customer, @JsonKey(name: 'booking_services')  List<BookedService> services = const <BookedService>[], @JsonKey(name: 'booking_status_history')  List<BookingEvent> history = const <BookingEvent>[], @JsonKey(name: 'booking_extras')  List<BookingExtra> extras = const <BookingExtra>[]}): _services = services,_history = history,_extras = extras;
  factory _Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

@override final  String id;
@override final  int bookingNumber;
@override final  DateTime startsAt;
@override final  DateTime endsAt;
@override final  BookingStatus status;
@override@JsonKey() final  bool useReward;
@override final  String? customerNote;
@override final  String? cancelReason;
@override@JsonKey(name: 'vehicles') final  Vehicle? vehicle;
/// Loaded for the panel only.
@override@JsonKey(name: 'profiles') final  Profile? customer;
 final  List<BookedService> _services;
@override@JsonKey(name: 'booking_services') List<BookedService> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

 final  List<BookingEvent> _history;
@override@JsonKey(name: 'booking_status_history') List<BookingEvent> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

 final  List<BookingExtra> _extras;
@override@JsonKey(name: 'booking_extras') List<BookingExtra> get extras {
  if (_extras is EqualUnmodifiableListView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extras);
}


/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCopyWith<_Booking> get copyWith => __$BookingCopyWithImpl<_Booking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingNumber, bookingNumber) || other.bookingNumber == bookingNumber)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.useReward, useReward) || other.useReward == useReward)&&(identical(other.customerNote, customerNote) || other.customerNote == customerNote)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle)&&(identical(other.customer, customer) || other.customer == customer)&&const DeepCollectionEquality().equals(other.services, _services)&&const DeepCollectionEquality().equals(other.history, _history)&&const DeepCollectionEquality().equals(other.extras, _extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,bookingNumber,startsAt,endsAt,status,useReward,customerNote,cancelReason,vehicle,customer,const DeepCollectionEquality().hash(_services),const DeepCollectionEquality().hash(_history),const DeepCollectionEquality().hash(_extras));
}

@override
String toString() {
    return 'Booking(id: $id, bookingNumber: $bookingNumber, startsAt: $startsAt, endsAt: $endsAt, status: $status, useReward: $useReward, customerNote: $customerNote, cancelReason: $cancelReason, vehicle: $vehicle, customer: $customer, services: $services, history: $history, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 String id, int bookingNumber, DateTime startsAt, DateTime endsAt, BookingStatus status, bool useReward, String? customerNote, String? cancelReason,@JsonKey(name: 'vehicles') Vehicle? vehicle,@JsonKey(name: 'profiles') Profile? customer,@JsonKey(name: 'booking_services') List<BookedService> services,@JsonKey(name: 'booking_status_history') List<BookingEvent> history,@JsonKey(name: 'booking_extras') List<BookingExtra> extras
});


@override $VehicleCopyWith<$Res>? get vehicle;@override $ProfileCopyWith<$Res>? get customer;

}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingNumber = null,Object? startsAt = null,Object? endsAt = null,Object? status = null,Object? useReward = null,Object? customerNote = freezed,Object? cancelReason = freezed,Object? vehicle = freezed,Object? customer = freezed,Object? services = null,Object? history = null,Object? extras = null,}) {
  return _then(_Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingNumber: null == bookingNumber ? _self.bookingNumber : bookingNumber // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,useReward: null == useReward ? _self.useReward : useReward // ignore: cast_nullable_to_non_nullable
as bool,customerNote: freezed == customerNote ? _self.customerNote : customerNote // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<BookedService>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<BookingEvent>,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as List<BookingExtra>,
  ));
}

/// Create a copy of Booking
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
}/// Create a copy of Booking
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
mixin _$BookingSettings {

 int get capacity; int? get maxBookingsPerDay; int get maxActivePerCustomer; int get slotIntervalMinutes; int get minNoticeMinutes; int get maxDaysAhead; int get cancelCutoffMinutes;
/// Create a copy of BookingSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingSettingsCopyWith<BookingSettings> get copyWith => _$BookingSettingsCopyWithImpl<BookingSettings>(this as BookingSettings, _$identity);

  /// Serializes this BookingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingSettings&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.maxBookingsPerDay, _this.maxBookingsPerDay) || other.maxBookingsPerDay == _this.maxBookingsPerDay)&&(identical(other.maxActivePerCustomer, _this.maxActivePerCustomer) || other.maxActivePerCustomer == _this.maxActivePerCustomer)&&(identical(other.slotIntervalMinutes, _this.slotIntervalMinutes) || other.slotIntervalMinutes == _this.slotIntervalMinutes)&&(identical(other.minNoticeMinutes, _this.minNoticeMinutes) || other.minNoticeMinutes == _this.minNoticeMinutes)&&(identical(other.maxDaysAhead, _this.maxDaysAhead) || other.maxDaysAhead == _this.maxDaysAhead)&&(identical(other.cancelCutoffMinutes, _this.cancelCutoffMinutes) || other.cancelCutoffMinutes == _this.cancelCutoffMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingSettings;
  return Object.hash(runtimeType,_this.capacity,_this.maxBookingsPerDay,_this.maxActivePerCustomer,_this.slotIntervalMinutes,_this.minNoticeMinutes,_this.maxDaysAhead,_this.cancelCutoffMinutes);
}

@override
String toString() {
  final _this = this as BookingSettings;
  return 'BookingSettings(capacity: ${_this.capacity}, maxBookingsPerDay: ${_this.maxBookingsPerDay}, maxActivePerCustomer: ${_this.maxActivePerCustomer}, slotIntervalMinutes: ${_this.slotIntervalMinutes}, minNoticeMinutes: ${_this.minNoticeMinutes}, maxDaysAhead: ${_this.maxDaysAhead}, cancelCutoffMinutes: ${_this.cancelCutoffMinutes})';
}


}

/// @nodoc
abstract mixin class $BookingSettingsCopyWith<$Res>  {
  factory $BookingSettingsCopyWith(BookingSettings value, $Res Function(BookingSettings) _then) = _$BookingSettingsCopyWithImpl;
@useResult
$Res call({
 int capacity, int? maxBookingsPerDay, int maxActivePerCustomer, int slotIntervalMinutes, int minNoticeMinutes, int maxDaysAhead, int cancelCutoffMinutes
});




}
/// @nodoc
class _$BookingSettingsCopyWithImpl<$Res>
    implements $BookingSettingsCopyWith<$Res> {
  _$BookingSettingsCopyWithImpl(this._self, this._then);

  final BookingSettings _self;
  final $Res Function(BookingSettings) _then;

/// Create a copy of BookingSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? capacity = null,Object? maxBookingsPerDay = freezed,Object? maxActivePerCustomer = null,Object? slotIntervalMinutes = null,Object? minNoticeMinutes = null,Object? maxDaysAhead = null,Object? cancelCutoffMinutes = null,}) {
  return _then(BookingSettings(
capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,maxBookingsPerDay: freezed == maxBookingsPerDay ? _self.maxBookingsPerDay : maxBookingsPerDay // ignore: cast_nullable_to_non_nullable
as int?,maxActivePerCustomer: null == maxActivePerCustomer ? _self.maxActivePerCustomer : maxActivePerCustomer // ignore: cast_nullable_to_non_nullable
as int,slotIntervalMinutes: null == slotIntervalMinutes ? _self.slotIntervalMinutes : slotIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,minNoticeMinutes: null == minNoticeMinutes ? _self.minNoticeMinutes : minNoticeMinutes // ignore: cast_nullable_to_non_nullable
as int,maxDaysAhead: null == maxDaysAhead ? _self.maxDaysAhead : maxDaysAhead // ignore: cast_nullable_to_non_nullable
as int,cancelCutoffMinutes: null == cancelCutoffMinutes ? _self.cancelCutoffMinutes : cancelCutoffMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingSettings].
extension BookingSettingsPatterns on BookingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingSettings value)  $default,){
final _that = this;
switch (_that) {
case _BookingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _BookingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int capacity,  int? maxBookingsPerDay,  int maxActivePerCustomer,  int slotIntervalMinutes,  int minNoticeMinutes,  int maxDaysAhead,  int cancelCutoffMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingSettings() when $default != null:
return $default(_that.capacity,_that.maxBookingsPerDay,_that.maxActivePerCustomer,_that.slotIntervalMinutes,_that.minNoticeMinutes,_that.maxDaysAhead,_that.cancelCutoffMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int capacity,  int? maxBookingsPerDay,  int maxActivePerCustomer,  int slotIntervalMinutes,  int minNoticeMinutes,  int maxDaysAhead,  int cancelCutoffMinutes)  $default,) {final _that = this;
switch (_that) {
case _BookingSettings():
return $default(_that.capacity,_that.maxBookingsPerDay,_that.maxActivePerCustomer,_that.slotIntervalMinutes,_that.minNoticeMinutes,_that.maxDaysAhead,_that.cancelCutoffMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int capacity,  int? maxBookingsPerDay,  int maxActivePerCustomer,  int slotIntervalMinutes,  int minNoticeMinutes,  int maxDaysAhead,  int cancelCutoffMinutes)?  $default,) {final _that = this;
switch (_that) {
case _BookingSettings() when $default != null:
return $default(_that.capacity,_that.maxBookingsPerDay,_that.maxActivePerCustomer,_that.slotIntervalMinutes,_that.minNoticeMinutes,_that.maxDaysAhead,_that.cancelCutoffMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingSettings implements BookingSettings {
  const _BookingSettings({required this.capacity, this.maxBookingsPerDay, required this.maxActivePerCustomer, required this.slotIntervalMinutes, required this.minNoticeMinutes, required this.maxDaysAhead, required this.cancelCutoffMinutes});
  factory _BookingSettings.fromJson(Map<String, dynamic> json) => _$BookingSettingsFromJson(json);

@override final  int capacity;
@override final  int? maxBookingsPerDay;
@override final  int maxActivePerCustomer;
@override final  int slotIntervalMinutes;
@override final  int minNoticeMinutes;
@override final  int maxDaysAhead;
@override final  int cancelCutoffMinutes;

/// Create a copy of BookingSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingSettingsCopyWith<_BookingSettings> get copyWith => __$BookingSettingsCopyWithImpl<_BookingSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingSettings&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.maxBookingsPerDay, maxBookingsPerDay) || other.maxBookingsPerDay == maxBookingsPerDay)&&(identical(other.maxActivePerCustomer, maxActivePerCustomer) || other.maxActivePerCustomer == maxActivePerCustomer)&&(identical(other.slotIntervalMinutes, slotIntervalMinutes) || other.slotIntervalMinutes == slotIntervalMinutes)&&(identical(other.minNoticeMinutes, minNoticeMinutes) || other.minNoticeMinutes == minNoticeMinutes)&&(identical(other.maxDaysAhead, maxDaysAhead) || other.maxDaysAhead == maxDaysAhead)&&(identical(other.cancelCutoffMinutes, cancelCutoffMinutes) || other.cancelCutoffMinutes == cancelCutoffMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,capacity,maxBookingsPerDay,maxActivePerCustomer,slotIntervalMinutes,minNoticeMinutes,maxDaysAhead,cancelCutoffMinutes);
}

@override
String toString() {
    return 'BookingSettings(capacity: $capacity, maxBookingsPerDay: $maxBookingsPerDay, maxActivePerCustomer: $maxActivePerCustomer, slotIntervalMinutes: $slotIntervalMinutes, minNoticeMinutes: $minNoticeMinutes, maxDaysAhead: $maxDaysAhead, cancelCutoffMinutes: $cancelCutoffMinutes)';
}


}

/// @nodoc
abstract mixin class _$BookingSettingsCopyWith<$Res> implements $BookingSettingsCopyWith<$Res> {
  factory _$BookingSettingsCopyWith(_BookingSettings value, $Res Function(_BookingSettings) _then) = __$BookingSettingsCopyWithImpl;
@override @useResult
$Res call({
 int capacity, int? maxBookingsPerDay, int maxActivePerCustomer, int slotIntervalMinutes, int minNoticeMinutes, int maxDaysAhead, int cancelCutoffMinutes
});




}
/// @nodoc
class __$BookingSettingsCopyWithImpl<$Res>
    implements _$BookingSettingsCopyWith<$Res> {
  __$BookingSettingsCopyWithImpl(this._self, this._then);

  final _BookingSettings _self;
  final $Res Function(_BookingSettings) _then;

/// Create a copy of BookingSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? capacity = null,Object? maxBookingsPerDay = freezed,Object? maxActivePerCustomer = null,Object? slotIntervalMinutes = null,Object? minNoticeMinutes = null,Object? maxDaysAhead = null,Object? cancelCutoffMinutes = null,}) {
  return _then(_BookingSettings(
capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,maxBookingsPerDay: freezed == maxBookingsPerDay ? _self.maxBookingsPerDay : maxBookingsPerDay // ignore: cast_nullable_to_non_nullable
as int?,maxActivePerCustomer: null == maxActivePerCustomer ? _self.maxActivePerCustomer : maxActivePerCustomer // ignore: cast_nullable_to_non_nullable
as int,slotIntervalMinutes: null == slotIntervalMinutes ? _self.slotIntervalMinutes : slotIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,minNoticeMinutes: null == minNoticeMinutes ? _self.minNoticeMinutes : minNoticeMinutes // ignore: cast_nullable_to_non_nullable
as int,maxDaysAhead: null == maxDaysAhead ? _self.maxDaysAhead : maxDaysAhead // ignore: cast_nullable_to_non_nullable
as int,cancelCutoffMinutes: null == cancelCutoffMinutes ? _self.cancelCutoffMinutes : cancelCutoffMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BusinessHours {

 String get id; int get weekday; String get opensAt; String get closesAt;
/// Create a copy of BusinessHours
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessHoursCopyWith<BusinessHours> get copyWith => _$BusinessHoursCopyWithImpl<BusinessHours>(this as BusinessHours, _$identity);

  /// Serializes this BusinessHours to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BusinessHours;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessHours&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.opensAt, _this.opensAt) || other.opensAt == _this.opensAt)&&(identical(other.closesAt, _this.closesAt) || other.closesAt == _this.closesAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BusinessHours;
  return Object.hash(runtimeType,_this.id,_this.weekday,_this.opensAt,_this.closesAt);
}

@override
String toString() {
  final _this = this as BusinessHours;
  return 'BusinessHours(id: ${_this.id}, weekday: ${_this.weekday}, opensAt: ${_this.opensAt}, closesAt: ${_this.closesAt})';
}


}

/// @nodoc
abstract mixin class $BusinessHoursCopyWith<$Res>  {
  factory $BusinessHoursCopyWith(BusinessHours value, $Res Function(BusinessHours) _then) = _$BusinessHoursCopyWithImpl;
@useResult
$Res call({
 String id, int weekday, String opensAt, String closesAt
});




}
/// @nodoc
class _$BusinessHoursCopyWithImpl<$Res>
    implements $BusinessHoursCopyWith<$Res> {
  _$BusinessHoursCopyWithImpl(this._self, this._then);

  final BusinessHours _self;
  final $Res Function(BusinessHours) _then;

/// Create a copy of BusinessHours
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? weekday = null,Object? opensAt = null,Object? closesAt = null,}) {
  return _then(BusinessHours(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,opensAt: null == opensAt ? _self.opensAt : opensAt // ignore: cast_nullable_to_non_nullable
as String,closesAt: null == closesAt ? _self.closesAt : closesAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessHours].
extension BusinessHoursPatterns on BusinessHours {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessHours value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessHours() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessHours value)  $default,){
final _that = this;
switch (_that) {
case _BusinessHours():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessHours value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessHours() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int weekday,  String opensAt,  String closesAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessHours() when $default != null:
return $default(_that.id,_that.weekday,_that.opensAt,_that.closesAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int weekday,  String opensAt,  String closesAt)  $default,) {final _that = this;
switch (_that) {
case _BusinessHours():
return $default(_that.id,_that.weekday,_that.opensAt,_that.closesAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int weekday,  String opensAt,  String closesAt)?  $default,) {final _that = this;
switch (_that) {
case _BusinessHours() when $default != null:
return $default(_that.id,_that.weekday,_that.opensAt,_that.closesAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessHours implements BusinessHours {
  const _BusinessHours({required this.id, required this.weekday, required this.opensAt, required this.closesAt});
  factory _BusinessHours.fromJson(Map<String, dynamic> json) => _$BusinessHoursFromJson(json);

@override final  String id;
@override final  int weekday;
@override final  String opensAt;
@override final  String closesAt;

/// Create a copy of BusinessHours
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessHoursCopyWith<_BusinessHours> get copyWith => __$BusinessHoursCopyWithImpl<_BusinessHours>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessHoursToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessHours&&(identical(other.id, id) || other.id == id)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.opensAt, opensAt) || other.opensAt == opensAt)&&(identical(other.closesAt, closesAt) || other.closesAt == closesAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,weekday,opensAt,closesAt);
}

@override
String toString() {
    return 'BusinessHours(id: $id, weekday: $weekday, opensAt: $opensAt, closesAt: $closesAt)';
}


}

/// @nodoc
abstract mixin class _$BusinessHoursCopyWith<$Res> implements $BusinessHoursCopyWith<$Res> {
  factory _$BusinessHoursCopyWith(_BusinessHours value, $Res Function(_BusinessHours) _then) = __$BusinessHoursCopyWithImpl;
@override @useResult
$Res call({
 String id, int weekday, String opensAt, String closesAt
});




}
/// @nodoc
class __$BusinessHoursCopyWithImpl<$Res>
    implements _$BusinessHoursCopyWith<$Res> {
  __$BusinessHoursCopyWithImpl(this._self, this._then);

  final _BusinessHours _self;
  final $Res Function(_BusinessHours) _then;

/// Create a copy of BusinessHours
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? weekday = null,Object? opensAt = null,Object? closesAt = null,}) {
  return _then(_BusinessHours(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,opensAt: null == opensAt ? _self.opensAt : opensAt // ignore: cast_nullable_to_non_nullable
as String,closesAt: null == closesAt ? _self.closesAt : closesAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Holiday {

 String get id; DateTime get startsOn; DateTime get endsOn; String get nameAr; String? get nameEn;
/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolidayCopyWith<Holiday> get copyWith => _$HolidayCopyWithImpl<Holiday>(this as Holiday, _$identity);

  /// Serializes this Holiday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Holiday;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Holiday&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Holiday;
  return Object.hash(runtimeType,_this.id,_this.startsOn,_this.endsOn,_this.nameAr,_this.nameEn);
}

@override
String toString() {
  final _this = this as Holiday;
  return 'Holiday(id: ${_this.id}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn})';
}


}

/// @nodoc
abstract mixin class $HolidayCopyWith<$Res>  {
  factory $HolidayCopyWith(Holiday value, $Res Function(Holiday) _then) = _$HolidayCopyWithImpl;
@useResult
$Res call({
 String id, DateTime startsOn, DateTime endsOn, String nameAr, String? nameEn
});




}
/// @nodoc
class _$HolidayCopyWithImpl<$Res>
    implements $HolidayCopyWith<$Res> {
  _$HolidayCopyWithImpl(this._self, this._then);

  final Holiday _self;
  final $Res Function(Holiday) _then;

/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startsOn = null,Object? endsOn = null,Object? nameAr = null,Object? nameEn = freezed,}) {
  return _then(Holiday(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsOn: null == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Holiday].
extension HolidayPatterns on Holiday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Holiday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Holiday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Holiday value)  $default,){
final _that = this;
switch (_that) {
case _Holiday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Holiday value)?  $default,){
final _that = this;
switch (_that) {
case _Holiday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime startsOn,  DateTime endsOn,  String nameAr,  String? nameEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Holiday() when $default != null:
return $default(_that.id,_that.startsOn,_that.endsOn,_that.nameAr,_that.nameEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime startsOn,  DateTime endsOn,  String nameAr,  String? nameEn)  $default,) {final _that = this;
switch (_that) {
case _Holiday():
return $default(_that.id,_that.startsOn,_that.endsOn,_that.nameAr,_that.nameEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime startsOn,  DateTime endsOn,  String nameAr,  String? nameEn)?  $default,) {final _that = this;
switch (_that) {
case _Holiday() when $default != null:
return $default(_that.id,_that.startsOn,_that.endsOn,_that.nameAr,_that.nameEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Holiday implements Holiday {
  const _Holiday({required this.id, required this.startsOn, required this.endsOn, required this.nameAr, this.nameEn});
  factory _Holiday.fromJson(Map<String, dynamic> json) => _$HolidayFromJson(json);

@override final  String id;
@override final  DateTime startsOn;
@override final  DateTime endsOn;
@override final  String nameAr;
@override final  String? nameEn;

/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HolidayCopyWith<_Holiday> get copyWith => __$HolidayCopyWithImpl<_Holiday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HolidayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Holiday&&(identical(other.id, id) || other.id == id)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,startsOn,endsOn,nameAr,nameEn);
}

@override
String toString() {
    return 'Holiday(id: $id, startsOn: $startsOn, endsOn: $endsOn, nameAr: $nameAr, nameEn: $nameEn)';
}


}

/// @nodoc
abstract mixin class _$HolidayCopyWith<$Res> implements $HolidayCopyWith<$Res> {
  factory _$HolidayCopyWith(_Holiday value, $Res Function(_Holiday) _then) = __$HolidayCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime startsOn, DateTime endsOn, String nameAr, String? nameEn
});




}
/// @nodoc
class __$HolidayCopyWithImpl<$Res>
    implements _$HolidayCopyWith<$Res> {
  __$HolidayCopyWithImpl(this._self, this._then);

  final _Holiday _self;
  final $Res Function(_Holiday) _then;

/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startsOn = null,Object? endsOn = null,Object? nameAr = null,Object? nameEn = freezed,}) {
  return _then(_Holiday(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsOn: null == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
