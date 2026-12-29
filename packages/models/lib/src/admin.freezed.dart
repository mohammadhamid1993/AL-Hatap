// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InventoryItem {

 String get productId; int get quantity; int get lowStockThreshold;@JsonKey(name: 'products') Product get product;
/// Create a copy of InventoryItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryItemCopyWith<InventoryItem> get copyWith => _$InventoryItemCopyWithImpl<InventoryItem>(this as InventoryItem, _$identity);

  /// Serializes this InventoryItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InventoryItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryItem&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.product, _this.product) || other.product == _this.product));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InventoryItem;
  return Object.hash(runtimeType,_this.productId,_this.quantity,_this.lowStockThreshold,_this.product);
}

@override
String toString() {
  final _this = this as InventoryItem;
  return 'InventoryItem(productId: ${_this.productId}, quantity: ${_this.quantity}, lowStockThreshold: ${_this.lowStockThreshold}, product: ${_this.product})';
}


}

/// @nodoc
abstract mixin class $InventoryItemCopyWith<$Res>  {
  factory $InventoryItemCopyWith(InventoryItem value, $Res Function(InventoryItem) _then) = _$InventoryItemCopyWithImpl;
@useResult
$Res call({
 String productId, int quantity, int lowStockThreshold,@JsonKey(name: 'products') Product product
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$InventoryItemCopyWithImpl<$Res>
    implements $InventoryItemCopyWith<$Res> {
  _$InventoryItemCopyWithImpl(this._self, this._then);

  final InventoryItem _self;
  final $Res Function(InventoryItem) _then;

/// Create a copy of InventoryItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? quantity = null,Object? lowStockThreshold = null,Object? product = null,}) {
  return _then(InventoryItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,
  ));
}
/// Create a copy of InventoryItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventoryItem].
extension InventoryItemPatterns on InventoryItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryItem value)  $default,){
final _that = this;
switch (_that) {
case _InventoryItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryItem value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  int quantity,  int lowStockThreshold, @JsonKey(name: 'products')  Product product)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryItem() when $default != null:
return $default(_that.productId,_that.quantity,_that.lowStockThreshold,_that.product);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  int quantity,  int lowStockThreshold, @JsonKey(name: 'products')  Product product)  $default,) {final _that = this;
switch (_that) {
case _InventoryItem():
return $default(_that.productId,_that.quantity,_that.lowStockThreshold,_that.product);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  int quantity,  int lowStockThreshold, @JsonKey(name: 'products')  Product product)?  $default,) {final _that = this;
switch (_that) {
case _InventoryItem() when $default != null:
return $default(_that.productId,_that.quantity,_that.lowStockThreshold,_that.product);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventoryItem extends InventoryItem {
  const _InventoryItem({required this.productId, required this.quantity, required this.lowStockThreshold, @JsonKey(name: 'products') required this.product}): super._();
  factory _InventoryItem.fromJson(Map<String, dynamic> json) => _$InventoryItemFromJson(json);

@override final  String productId;
@override final  int quantity;
@override final  int lowStockThreshold;
@override@JsonKey(name: 'products') final  Product product;

/// Create a copy of InventoryItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryItemCopyWith<_InventoryItem> get copyWith => __$InventoryItemCopyWithImpl<_InventoryItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventoryItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.product, product) || other.product == product));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,quantity,lowStockThreshold,product);
}

@override
String toString() {
    return 'InventoryItem(productId: $productId, quantity: $quantity, lowStockThreshold: $lowStockThreshold, product: $product)';
}


}

/// @nodoc
abstract mixin class _$InventoryItemCopyWith<$Res> implements $InventoryItemCopyWith<$Res> {
  factory _$InventoryItemCopyWith(_InventoryItem value, $Res Function(_InventoryItem) _then) = __$InventoryItemCopyWithImpl;
@override @useResult
$Res call({
 String productId, int quantity, int lowStockThreshold,@JsonKey(name: 'products') Product product
});


@override $ProductCopyWith<$Res> get product;

}
/// @nodoc
class __$InventoryItemCopyWithImpl<$Res>
    implements _$InventoryItemCopyWith<$Res> {
  __$InventoryItemCopyWithImpl(this._self, this._then);

  final _InventoryItem _self;
  final $Res Function(_InventoryItem) _then;

/// Create a copy of InventoryItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,Object? lowStockThreshold = null,Object? product = null,}) {
  return _then(_InventoryItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,
  ));
}

/// Create a copy of InventoryItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// @nodoc
mixin _$InventoryMovement {

 int get id; int get delta; int get quantityAfter; StockReason get reason; String? get note; DateTime get createdAt;
/// Create a copy of InventoryMovement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryMovementCopyWith<InventoryMovement> get copyWith => _$InventoryMovementCopyWithImpl<InventoryMovement>(this as InventoryMovement, _$identity);

  /// Serializes this InventoryMovement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InventoryMovement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryMovement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.delta, _this.delta) || other.delta == _this.delta)&&(identical(other.quantityAfter, _this.quantityAfter) || other.quantityAfter == _this.quantityAfter)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InventoryMovement;
  return Object.hash(runtimeType,_this.id,_this.delta,_this.quantityAfter,_this.reason,_this.note,_this.createdAt);
}

@override
String toString() {
  final _this = this as InventoryMovement;
  return 'InventoryMovement(id: ${_this.id}, delta: ${_this.delta}, quantityAfter: ${_this.quantityAfter}, reason: ${_this.reason}, note: ${_this.note}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InventoryMovementCopyWith<$Res>  {
  factory $InventoryMovementCopyWith(InventoryMovement value, $Res Function(InventoryMovement) _then) = _$InventoryMovementCopyWithImpl;
@useResult
$Res call({
 int id, int delta, int quantityAfter, StockReason reason, String? note, DateTime createdAt
});




}
/// @nodoc
class _$InventoryMovementCopyWithImpl<$Res>
    implements $InventoryMovementCopyWith<$Res> {
  _$InventoryMovementCopyWithImpl(this._self, this._then);

  final InventoryMovement _self;
  final $Res Function(InventoryMovement) _then;

/// Create a copy of InventoryMovement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? delta = null,Object? quantityAfter = null,Object? reason = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(InventoryMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,quantityAfter: null == quantityAfter ? _self.quantityAfter : quantityAfter // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as StockReason,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryMovement].
extension InventoryMovementPatterns on InventoryMovement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryMovement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryMovement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryMovement value)  $default,){
final _that = this;
switch (_that) {
case _InventoryMovement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryMovement value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryMovement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int delta,  int quantityAfter,  StockReason reason,  String? note,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryMovement() when $default != null:
return $default(_that.id,_that.delta,_that.quantityAfter,_that.reason,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int delta,  int quantityAfter,  StockReason reason,  String? note,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _InventoryMovement():
return $default(_that.id,_that.delta,_that.quantityAfter,_that.reason,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int delta,  int quantityAfter,  StockReason reason,  String? note,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InventoryMovement() when $default != null:
return $default(_that.id,_that.delta,_that.quantityAfter,_that.reason,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventoryMovement implements InventoryMovement {
  const _InventoryMovement({required this.id, required this.delta, required this.quantityAfter, required this.reason, this.note, required this.createdAt});
  factory _InventoryMovement.fromJson(Map<String, dynamic> json) => _$InventoryMovementFromJson(json);

@override final  int id;
@override final  int delta;
@override final  int quantityAfter;
@override final  StockReason reason;
@override final  String? note;
@override final  DateTime createdAt;

/// Create a copy of InventoryMovement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryMovementCopyWith<_InventoryMovement> get copyWith => __$InventoryMovementCopyWithImpl<_InventoryMovement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventoryMovementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryMovement&&(identical(other.id, id) || other.id == id)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.quantityAfter, quantityAfter) || other.quantityAfter == quantityAfter)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,delta,quantityAfter,reason,note,createdAt);
}

@override
String toString() {
    return 'InventoryMovement(id: $id, delta: $delta, quantityAfter: $quantityAfter, reason: $reason, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InventoryMovementCopyWith<$Res> implements $InventoryMovementCopyWith<$Res> {
  factory _$InventoryMovementCopyWith(_InventoryMovement value, $Res Function(_InventoryMovement) _then) = __$InventoryMovementCopyWithImpl;
@override @useResult
$Res call({
 int id, int delta, int quantityAfter, StockReason reason, String? note, DateTime createdAt
});




}
/// @nodoc
class __$InventoryMovementCopyWithImpl<$Res>
    implements _$InventoryMovementCopyWith<$Res> {
  __$InventoryMovementCopyWithImpl(this._self, this._then);

  final _InventoryMovement _self;
  final $Res Function(_InventoryMovement) _then;

/// Create a copy of InventoryMovement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? delta = null,Object? quantityAfter = null,Object? reason = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_InventoryMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,quantityAfter: null == quantityAfter ? _self.quantityAfter : quantityAfter // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as StockReason,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$PendingStockChange {

/// Makes sending it twice harmless.
 String get requestId; String get productId; String get productName; int get delta; StockReason get reason; String? get note;/// Why the server refused it. Null while it has not been tried.
 String? get refusal;
/// Create a copy of PendingStockChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingStockChangeCopyWith<PendingStockChange> get copyWith => _$PendingStockChangeCopyWithImpl<PendingStockChange>(this as PendingStockChange, _$identity);

  /// Serializes this PendingStockChange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingStockChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingStockChange&&(identical(other.requestId, _this.requestId) || other.requestId == _this.requestId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.productName, _this.productName) || other.productName == _this.productName)&&(identical(other.delta, _this.delta) || other.delta == _this.delta)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.refusal, _this.refusal) || other.refusal == _this.refusal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingStockChange;
  return Object.hash(runtimeType,_this.requestId,_this.productId,_this.productName,_this.delta,_this.reason,_this.note,_this.refusal);
}

@override
String toString() {
  final _this = this as PendingStockChange;
  return 'PendingStockChange(requestId: ${_this.requestId}, productId: ${_this.productId}, productName: ${_this.productName}, delta: ${_this.delta}, reason: ${_this.reason}, note: ${_this.note}, refusal: ${_this.refusal})';
}


}

/// @nodoc
abstract mixin class $PendingStockChangeCopyWith<$Res>  {
  factory $PendingStockChangeCopyWith(PendingStockChange value, $Res Function(PendingStockChange) _then) = _$PendingStockChangeCopyWithImpl;
@useResult
$Res call({
 String requestId, String productId, String productName, int delta, StockReason reason, String? note, String? refusal
});




}
/// @nodoc
class _$PendingStockChangeCopyWithImpl<$Res>
    implements $PendingStockChangeCopyWith<$Res> {
  _$PendingStockChangeCopyWithImpl(this._self, this._then);

  final PendingStockChange _self;
  final $Res Function(PendingStockChange) _then;

/// Create a copy of PendingStockChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? productId = null,Object? productName = null,Object? delta = null,Object? reason = null,Object? note = freezed,Object? refusal = freezed,}) {
  return _then(PendingStockChange(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as StockReason,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,refusal: freezed == refusal ? _self.refusal : refusal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingStockChange].
extension PendingStockChangePatterns on PendingStockChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingStockChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingStockChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingStockChange value)  $default,){
final _that = this;
switch (_that) {
case _PendingStockChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingStockChange value)?  $default,){
final _that = this;
switch (_that) {
case _PendingStockChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  String productId,  String productName,  int delta,  StockReason reason,  String? note,  String? refusal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingStockChange() when $default != null:
return $default(_that.requestId,_that.productId,_that.productName,_that.delta,_that.reason,_that.note,_that.refusal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  String productId,  String productName,  int delta,  StockReason reason,  String? note,  String? refusal)  $default,) {final _that = this;
switch (_that) {
case _PendingStockChange():
return $default(_that.requestId,_that.productId,_that.productName,_that.delta,_that.reason,_that.note,_that.refusal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  String productId,  String productName,  int delta,  StockReason reason,  String? note,  String? refusal)?  $default,) {final _that = this;
switch (_that) {
case _PendingStockChange() when $default != null:
return $default(_that.requestId,_that.productId,_that.productName,_that.delta,_that.reason,_that.note,_that.refusal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingStockChange implements PendingStockChange {
  const _PendingStockChange({required this.requestId, required this.productId, required this.productName, required this.delta, required this.reason, this.note, this.refusal});
  factory _PendingStockChange.fromJson(Map<String, dynamic> json) => _$PendingStockChangeFromJson(json);

/// Makes sending it twice harmless.
@override final  String requestId;
@override final  String productId;
@override final  String productName;
@override final  int delta;
@override final  StockReason reason;
@override final  String? note;
/// Why the server refused it. Null while it has not been tried.
@override final  String? refusal;

/// Create a copy of PendingStockChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingStockChangeCopyWith<_PendingStockChange> get copyWith => __$PendingStockChangeCopyWithImpl<_PendingStockChange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingStockChangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingStockChange&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.note, note) || other.note == note)&&(identical(other.refusal, refusal) || other.refusal == refusal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,requestId,productId,productName,delta,reason,note,refusal);
}

@override
String toString() {
    return 'PendingStockChange(requestId: $requestId, productId: $productId, productName: $productName, delta: $delta, reason: $reason, note: $note, refusal: $refusal)';
}


}

/// @nodoc
abstract mixin class _$PendingStockChangeCopyWith<$Res> implements $PendingStockChangeCopyWith<$Res> {
  factory _$PendingStockChangeCopyWith(_PendingStockChange value, $Res Function(_PendingStockChange) _then) = __$PendingStockChangeCopyWithImpl;
@override @useResult
$Res call({
 String requestId, String productId, String productName, int delta, StockReason reason, String? note, String? refusal
});




}
/// @nodoc
class __$PendingStockChangeCopyWithImpl<$Res>
    implements _$PendingStockChangeCopyWith<$Res> {
  __$PendingStockChangeCopyWithImpl(this._self, this._then);

  final _PendingStockChange _self;
  final $Res Function(_PendingStockChange) _then;

/// Create a copy of PendingStockChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? productId = null,Object? productName = null,Object? delta = null,Object? reason = null,Object? note = freezed,Object? refusal = freezed,}) {
  return _then(_PendingStockChange(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as StockReason,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,refusal: freezed == refusal ? _self.refusal : refusal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ResetRequest {

 String get id; String get phone; ResetStatus get status; DateTime? get expiresAt; DateTime get createdAt;
/// Create a copy of ResetRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetRequestCopyWith<ResetRequest> get copyWith => _$ResetRequestCopyWithImpl<ResetRequest>(this as ResetRequest, _$identity);

  /// Serializes this ResetRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResetRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResetRequest;
  return Object.hash(runtimeType,_this.id,_this.phone,_this.status,_this.expiresAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as ResetRequest;
  return 'ResetRequest(id: ${_this.id}, phone: ${_this.phone}, status: ${_this.status}, expiresAt: ${_this.expiresAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ResetRequestCopyWith<$Res>  {
  factory $ResetRequestCopyWith(ResetRequest value, $Res Function(ResetRequest) _then) = _$ResetRequestCopyWithImpl;
@useResult
$Res call({
 String id, String phone, ResetStatus status, DateTime? expiresAt, DateTime createdAt
});




}
/// @nodoc
class _$ResetRequestCopyWithImpl<$Res>
    implements $ResetRequestCopyWith<$Res> {
  _$ResetRequestCopyWithImpl(this._self, this._then);

  final ResetRequest _self;
  final $Res Function(ResetRequest) _then;

/// Create a copy of ResetRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = null,Object? status = null,Object? expiresAt = freezed,Object? createdAt = null,}) {
  return _then(ResetRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ResetStatus,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetRequest].
extension ResetRequestPatterns on ResetRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetRequest value)  $default,){
final _that = this;
switch (_that) {
case _ResetRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ResetRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String phone,  ResetStatus status,  DateTime? expiresAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetRequest() when $default != null:
return $default(_that.id,_that.phone,_that.status,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String phone,  ResetStatus status,  DateTime? expiresAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ResetRequest():
return $default(_that.id,_that.phone,_that.status,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String phone,  ResetStatus status,  DateTime? expiresAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ResetRequest() when $default != null:
return $default(_that.id,_that.phone,_that.status,_that.expiresAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResetRequest implements ResetRequest {
  const _ResetRequest({required this.id, required this.phone, required this.status, this.expiresAt, required this.createdAt});
  factory _ResetRequest.fromJson(Map<String, dynamic> json) => _$ResetRequestFromJson(json);

@override final  String id;
@override final  String phone;
@override final  ResetStatus status;
@override final  DateTime? expiresAt;
@override final  DateTime createdAt;

/// Create a copy of ResetRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetRequestCopyWith<_ResetRequest> get copyWith => __$ResetRequestCopyWithImpl<_ResetRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResetRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,phone,status,expiresAt,createdAt);
}

@override
String toString() {
    return 'ResetRequest(id: $id, phone: $phone, status: $status, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ResetRequestCopyWith<$Res> implements $ResetRequestCopyWith<$Res> {
  factory _$ResetRequestCopyWith(_ResetRequest value, $Res Function(_ResetRequest) _then) = __$ResetRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String phone, ResetStatus status, DateTime? expiresAt, DateTime createdAt
});




}
/// @nodoc
class __$ResetRequestCopyWithImpl<$Res>
    implements _$ResetRequestCopyWith<$Res> {
  __$ResetRequestCopyWithImpl(this._self, this._then);

  final _ResetRequest _self;
  final $Res Function(_ResetRequest) _then;

/// Create a copy of ResetRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = null,Object? status = null,Object? expiresAt = freezed,Object? createdAt = null,}) {
  return _then(_ResetRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ResetStatus,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$IssuedCode {

 String get code; String get phone; DateTime get expiresAt;
/// Create a copy of IssuedCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuedCodeCopyWith<IssuedCode> get copyWith => _$IssuedCodeCopyWithImpl<IssuedCode>(this as IssuedCode, _$identity);

  /// Serializes this IssuedCode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IssuedCode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuedCode&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IssuedCode;
  return Object.hash(runtimeType,_this.code,_this.phone,_this.expiresAt);
}

@override
String toString() {
  final _this = this as IssuedCode;
  return 'IssuedCode(code: ${_this.code}, phone: ${_this.phone}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $IssuedCodeCopyWith<$Res>  {
  factory $IssuedCodeCopyWith(IssuedCode value, $Res Function(IssuedCode) _then) = _$IssuedCodeCopyWithImpl;
@useResult
$Res call({
 String code, String phone, DateTime expiresAt
});




}
/// @nodoc
class _$IssuedCodeCopyWithImpl<$Res>
    implements $IssuedCodeCopyWith<$Res> {
  _$IssuedCodeCopyWithImpl(this._self, this._then);

  final IssuedCode _self;
  final $Res Function(IssuedCode) _then;

/// Create a copy of IssuedCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? phone = null,Object? expiresAt = null,}) {
  return _then(IssuedCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [IssuedCode].
extension IssuedCodePatterns on IssuedCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssuedCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssuedCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssuedCode value)  $default,){
final _that = this;
switch (_that) {
case _IssuedCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssuedCode value)?  $default,){
final _that = this;
switch (_that) {
case _IssuedCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String phone,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssuedCode() when $default != null:
return $default(_that.code,_that.phone,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String phone,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _IssuedCode():
return $default(_that.code,_that.phone,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String phone,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _IssuedCode() when $default != null:
return $default(_that.code,_that.phone,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssuedCode implements IssuedCode {
  const _IssuedCode({required this.code, required this.phone, required this.expiresAt});
  factory _IssuedCode.fromJson(Map<String, dynamic> json) => _$IssuedCodeFromJson(json);

@override final  String code;
@override final  String phone;
@override final  DateTime expiresAt;

/// Create a copy of IssuedCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssuedCodeCopyWith<_IssuedCode> get copyWith => __$IssuedCodeCopyWithImpl<_IssuedCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssuedCodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssuedCode&&(identical(other.code, code) || other.code == code)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,phone,expiresAt);
}

@override
String toString() {
    return 'IssuedCode(code: $code, phone: $phone, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$IssuedCodeCopyWith<$Res> implements $IssuedCodeCopyWith<$Res> {
  factory _$IssuedCodeCopyWith(_IssuedCode value, $Res Function(_IssuedCode) _then) = __$IssuedCodeCopyWithImpl;
@override @useResult
$Res call({
 String code, String phone, DateTime expiresAt
});




}
/// @nodoc
class __$IssuedCodeCopyWithImpl<$Res>
    implements _$IssuedCodeCopyWith<$Res> {
  __$IssuedCodeCopyWithImpl(this._self, this._then);

  final _IssuedCode _self;
  final $Res Function(_IssuedCode) _then;

/// Create a copy of IssuedCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? phone = null,Object? expiresAt = null,}) {
  return _then(_IssuedCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$Revenue {

 int get products; int get delivery; int get services; int get total;
/// Create a copy of Revenue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevenueCopyWith<Revenue> get copyWith => _$RevenueCopyWithImpl<Revenue>(this as Revenue, _$identity);

  /// Serializes this Revenue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Revenue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Revenue&&(identical(other.products, _this.products) || other.products == _this.products)&&(identical(other.delivery, _this.delivery) || other.delivery == _this.delivery)&&(identical(other.services, _this.services) || other.services == _this.services)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Revenue;
  return Object.hash(runtimeType,_this.products,_this.delivery,_this.services,_this.total);
}

@override
String toString() {
  final _this = this as Revenue;
  return 'Revenue(products: ${_this.products}, delivery: ${_this.delivery}, services: ${_this.services}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $RevenueCopyWith<$Res>  {
  factory $RevenueCopyWith(Revenue value, $Res Function(Revenue) _then) = _$RevenueCopyWithImpl;
@useResult
$Res call({
 int products, int delivery, int services, int total
});




}
/// @nodoc
class _$RevenueCopyWithImpl<$Res>
    implements $RevenueCopyWith<$Res> {
  _$RevenueCopyWithImpl(this._self, this._then);

  final Revenue _self;
  final $Res Function(Revenue) _then;

/// Create a copy of Revenue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? delivery = null,Object? services = null,Object? total = null,}) {
  return _then(Revenue(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as int,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as int,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Revenue].
extension RevenuePatterns on Revenue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Revenue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Revenue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Revenue value)  $default,){
final _that = this;
switch (_that) {
case _Revenue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Revenue value)?  $default,){
final _that = this;
switch (_that) {
case _Revenue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int products,  int delivery,  int services,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Revenue() when $default != null:
return $default(_that.products,_that.delivery,_that.services,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int products,  int delivery,  int services,  int total)  $default,) {final _that = this;
switch (_that) {
case _Revenue():
return $default(_that.products,_that.delivery,_that.services,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int products,  int delivery,  int services,  int total)?  $default,) {final _that = this;
switch (_that) {
case _Revenue() when $default != null:
return $default(_that.products,_that.delivery,_that.services,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Revenue implements Revenue {
  const _Revenue({required this.products, required this.delivery, required this.services, required this.total});
  factory _Revenue.fromJson(Map<String, dynamic> json) => _$RevenueFromJson(json);

@override final  int products;
@override final  int delivery;
@override final  int services;
@override final  int total;

/// Create a copy of Revenue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevenueCopyWith<_Revenue> get copyWith => __$RevenueCopyWithImpl<_Revenue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevenueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Revenue&&(identical(other.products, products) || other.products == products)&&(identical(other.delivery, delivery) || other.delivery == delivery)&&(identical(other.services, services) || other.services == services)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,products,delivery,services,total);
}

@override
String toString() {
    return 'Revenue(products: $products, delivery: $delivery, services: $services, total: $total)';
}


}

/// @nodoc
abstract mixin class _$RevenueCopyWith<$Res> implements $RevenueCopyWith<$Res> {
  factory _$RevenueCopyWith(_Revenue value, $Res Function(_Revenue) _then) = __$RevenueCopyWithImpl;
@override @useResult
$Res call({
 int products, int delivery, int services, int total
});




}
/// @nodoc
class __$RevenueCopyWithImpl<$Res>
    implements _$RevenueCopyWith<$Res> {
  __$RevenueCopyWithImpl(this._self, this._then);

  final _Revenue _self;
  final $Res Function(_Revenue) _then;

/// Create a copy of Revenue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? delivery = null,Object? services = null,Object? total = null,}) {
  return _then(_Revenue(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as int,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as int,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Dashboard {

/// Null for staff who may not see reports.
 Revenue? get revenue;/// Keyed by the statuses' wire values.
 Map<String, int> get ordersByStatus; Map<String, int> get bookingsByStatus; int get newCustomers; int get totalCustomers; int get ordersWaiting; int get bookingsWaiting; int get passwordRequestsWaiting; int get lowStockProducts;
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCopyWith<Dashboard> get copyWith => _$DashboardCopyWithImpl<Dashboard>(this as Dashboard, _$identity);

  /// Serializes this Dashboard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Dashboard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Dashboard&&(identical(other.revenue, _this.revenue) || other.revenue == _this.revenue)&&const DeepCollectionEquality().equals(other.ordersByStatus, _this.ordersByStatus)&&const DeepCollectionEquality().equals(other.bookingsByStatus, _this.bookingsByStatus)&&(identical(other.newCustomers, _this.newCustomers) || other.newCustomers == _this.newCustomers)&&(identical(other.totalCustomers, _this.totalCustomers) || other.totalCustomers == _this.totalCustomers)&&(identical(other.ordersWaiting, _this.ordersWaiting) || other.ordersWaiting == _this.ordersWaiting)&&(identical(other.bookingsWaiting, _this.bookingsWaiting) || other.bookingsWaiting == _this.bookingsWaiting)&&(identical(other.passwordRequestsWaiting, _this.passwordRequestsWaiting) || other.passwordRequestsWaiting == _this.passwordRequestsWaiting)&&(identical(other.lowStockProducts, _this.lowStockProducts) || other.lowStockProducts == _this.lowStockProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Dashboard;
  return Object.hash(runtimeType,_this.revenue,const DeepCollectionEquality().hash(_this.ordersByStatus),const DeepCollectionEquality().hash(_this.bookingsByStatus),_this.newCustomers,_this.totalCustomers,_this.ordersWaiting,_this.bookingsWaiting,_this.passwordRequestsWaiting,_this.lowStockProducts);
}

@override
String toString() {
  final _this = this as Dashboard;
  return 'Dashboard(revenue: ${_this.revenue}, ordersByStatus: ${_this.ordersByStatus}, bookingsByStatus: ${_this.bookingsByStatus}, newCustomers: ${_this.newCustomers}, totalCustomers: ${_this.totalCustomers}, ordersWaiting: ${_this.ordersWaiting}, bookingsWaiting: ${_this.bookingsWaiting}, passwordRequestsWaiting: ${_this.passwordRequestsWaiting}, lowStockProducts: ${_this.lowStockProducts})';
}


}

/// @nodoc
abstract mixin class $DashboardCopyWith<$Res>  {
  factory $DashboardCopyWith(Dashboard value, $Res Function(Dashboard) _then) = _$DashboardCopyWithImpl;
@useResult
$Res call({
 Revenue? revenue, Map<String, int> ordersByStatus, Map<String, int> bookingsByStatus, int newCustomers, int totalCustomers, int ordersWaiting, int bookingsWaiting, int passwordRequestsWaiting, int lowStockProducts
});


$RevenueCopyWith<$Res>? get revenue;

}
/// @nodoc
class _$DashboardCopyWithImpl<$Res>
    implements $DashboardCopyWith<$Res> {
  _$DashboardCopyWithImpl(this._self, this._then);

  final Dashboard _self;
  final $Res Function(Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revenue = freezed,Object? ordersByStatus = null,Object? bookingsByStatus = null,Object? newCustomers = null,Object? totalCustomers = null,Object? ordersWaiting = null,Object? bookingsWaiting = null,Object? passwordRequestsWaiting = null,Object? lowStockProducts = null,}) {
  return _then(Dashboard(
revenue: freezed == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as Revenue?,ordersByStatus: null == ordersByStatus ? _self.ordersByStatus : ordersByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,bookingsByStatus: null == bookingsByStatus ? _self.bookingsByStatus : bookingsByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,newCustomers: null == newCustomers ? _self.newCustomers : newCustomers // ignore: cast_nullable_to_non_nullable
as int,totalCustomers: null == totalCustomers ? _self.totalCustomers : totalCustomers // ignore: cast_nullable_to_non_nullable
as int,ordersWaiting: null == ordersWaiting ? _self.ordersWaiting : ordersWaiting // ignore: cast_nullable_to_non_nullable
as int,bookingsWaiting: null == bookingsWaiting ? _self.bookingsWaiting : bookingsWaiting // ignore: cast_nullable_to_non_nullable
as int,passwordRequestsWaiting: null == passwordRequestsWaiting ? _self.passwordRequestsWaiting : passwordRequestsWaiting // ignore: cast_nullable_to_non_nullable
as int,lowStockProducts: null == lowStockProducts ? _self.lowStockProducts : lowStockProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RevenueCopyWith<$Res>? get revenue {
    if (_self.revenue == null) {
    return null;
  }

  return $RevenueCopyWith<$Res>(_self.revenue!, (value) {
    return _then(_self.copyWith(revenue: value));
  });
}
}


/// Adds pattern-matching-related methods to [Dashboard].
extension DashboardPatterns on Dashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Dashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Dashboard value)  $default,){
final _that = this;
switch (_that) {
case _Dashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Dashboard value)?  $default,){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Revenue? revenue,  Map<String, int> ordersByStatus,  Map<String, int> bookingsByStatus,  int newCustomers,  int totalCustomers,  int ordersWaiting,  int bookingsWaiting,  int passwordRequestsWaiting,  int lowStockProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.revenue,_that.ordersByStatus,_that.bookingsByStatus,_that.newCustomers,_that.totalCustomers,_that.ordersWaiting,_that.bookingsWaiting,_that.passwordRequestsWaiting,_that.lowStockProducts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Revenue? revenue,  Map<String, int> ordersByStatus,  Map<String, int> bookingsByStatus,  int newCustomers,  int totalCustomers,  int ordersWaiting,  int bookingsWaiting,  int passwordRequestsWaiting,  int lowStockProducts)  $default,) {final _that = this;
switch (_that) {
case _Dashboard():
return $default(_that.revenue,_that.ordersByStatus,_that.bookingsByStatus,_that.newCustomers,_that.totalCustomers,_that.ordersWaiting,_that.bookingsWaiting,_that.passwordRequestsWaiting,_that.lowStockProducts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Revenue? revenue,  Map<String, int> ordersByStatus,  Map<String, int> bookingsByStatus,  int newCustomers,  int totalCustomers,  int ordersWaiting,  int bookingsWaiting,  int passwordRequestsWaiting,  int lowStockProducts)?  $default,) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.revenue,_that.ordersByStatus,_that.bookingsByStatus,_that.newCustomers,_that.totalCustomers,_that.ordersWaiting,_that.bookingsWaiting,_that.passwordRequestsWaiting,_that.lowStockProducts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Dashboard implements Dashboard {
  const _Dashboard({this.revenue, required  Map<String, int> ordersByStatus, required  Map<String, int> bookingsByStatus, required this.newCustomers, required this.totalCustomers, required this.ordersWaiting, required this.bookingsWaiting, required this.passwordRequestsWaiting, required this.lowStockProducts}): _ordersByStatus = ordersByStatus,_bookingsByStatus = bookingsByStatus;
  factory _Dashboard.fromJson(Map<String, dynamic> json) => _$DashboardFromJson(json);

/// Null for staff who may not see reports.
@override final  Revenue? revenue;
/// Keyed by the statuses' wire values.
 final  Map<String, int> _ordersByStatus;
/// Keyed by the statuses' wire values.
@override Map<String, int> get ordersByStatus {
  if (_ordersByStatus is EqualUnmodifiableMapView) return _ordersByStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ordersByStatus);
}

 final  Map<String, int> _bookingsByStatus;
@override Map<String, int> get bookingsByStatus {
  if (_bookingsByStatus is EqualUnmodifiableMapView) return _bookingsByStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_bookingsByStatus);
}

@override final  int newCustomers;
@override final  int totalCustomers;
@override final  int ordersWaiting;
@override final  int bookingsWaiting;
@override final  int passwordRequestsWaiting;
@override final  int lowStockProducts;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCopyWith<_Dashboard> get copyWith => __$DashboardCopyWithImpl<_Dashboard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Dashboard&&(identical(other.revenue, revenue) || other.revenue == revenue)&&const DeepCollectionEquality().equals(other.ordersByStatus, _ordersByStatus)&&const DeepCollectionEquality().equals(other.bookingsByStatus, _bookingsByStatus)&&(identical(other.newCustomers, newCustomers) || other.newCustomers == newCustomers)&&(identical(other.totalCustomers, totalCustomers) || other.totalCustomers == totalCustomers)&&(identical(other.ordersWaiting, ordersWaiting) || other.ordersWaiting == ordersWaiting)&&(identical(other.bookingsWaiting, bookingsWaiting) || other.bookingsWaiting == bookingsWaiting)&&(identical(other.passwordRequestsWaiting, passwordRequestsWaiting) || other.passwordRequestsWaiting == passwordRequestsWaiting)&&(identical(other.lowStockProducts, lowStockProducts) || other.lowStockProducts == lowStockProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,revenue,const DeepCollectionEquality().hash(_ordersByStatus),const DeepCollectionEquality().hash(_bookingsByStatus),newCustomers,totalCustomers,ordersWaiting,bookingsWaiting,passwordRequestsWaiting,lowStockProducts);
}

@override
String toString() {
    return 'Dashboard(revenue: $revenue, ordersByStatus: $ordersByStatus, bookingsByStatus: $bookingsByStatus, newCustomers: $newCustomers, totalCustomers: $totalCustomers, ordersWaiting: $ordersWaiting, bookingsWaiting: $bookingsWaiting, passwordRequestsWaiting: $passwordRequestsWaiting, lowStockProducts: $lowStockProducts)';
}


}

/// @nodoc
abstract mixin class _$DashboardCopyWith<$Res> implements $DashboardCopyWith<$Res> {
  factory _$DashboardCopyWith(_Dashboard value, $Res Function(_Dashboard) _then) = __$DashboardCopyWithImpl;
@override @useResult
$Res call({
 Revenue? revenue, Map<String, int> ordersByStatus, Map<String, int> bookingsByStatus, int newCustomers, int totalCustomers, int ordersWaiting, int bookingsWaiting, int passwordRequestsWaiting, int lowStockProducts
});


@override $RevenueCopyWith<$Res>? get revenue;

}
/// @nodoc
class __$DashboardCopyWithImpl<$Res>
    implements _$DashboardCopyWith<$Res> {
  __$DashboardCopyWithImpl(this._self, this._then);

  final _Dashboard _self;
  final $Res Function(_Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revenue = freezed,Object? ordersByStatus = null,Object? bookingsByStatus = null,Object? newCustomers = null,Object? totalCustomers = null,Object? ordersWaiting = null,Object? bookingsWaiting = null,Object? passwordRequestsWaiting = null,Object? lowStockProducts = null,}) {
  return _then(_Dashboard(
revenue: freezed == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as Revenue?,ordersByStatus: null == ordersByStatus ? _self._ordersByStatus : ordersByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,bookingsByStatus: null == bookingsByStatus ? _self._bookingsByStatus : bookingsByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,newCustomers: null == newCustomers ? _self.newCustomers : newCustomers // ignore: cast_nullable_to_non_nullable
as int,totalCustomers: null == totalCustomers ? _self.totalCustomers : totalCustomers // ignore: cast_nullable_to_non_nullable
as int,ordersWaiting: null == ordersWaiting ? _self.ordersWaiting : ordersWaiting // ignore: cast_nullable_to_non_nullable
as int,bookingsWaiting: null == bookingsWaiting ? _self.bookingsWaiting : bookingsWaiting // ignore: cast_nullable_to_non_nullable
as int,passwordRequestsWaiting: null == passwordRequestsWaiting ? _self.passwordRequestsWaiting : passwordRequestsWaiting // ignore: cast_nullable_to_non_nullable
as int,lowStockProducts: null == lowStockProducts ? _self.lowStockProducts : lowStockProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RevenueCopyWith<$Res>? get revenue {
    if (_self.revenue == null) {
    return null;
  }

  return $RevenueCopyWith<$Res>(_self.revenue!, (value) {
    return _then(_self.copyWith(revenue: value));
  });
}
}


/// @nodoc
mixin _$DailyReport {

 DateTime get day; int get ordersCompleted; int get productsRevenue; int get deliveryRevenue; int get servicesCompleted; int get servicesRevenue;
/// Create a copy of DailyReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyReportCopyWith<DailyReport> get copyWith => _$DailyReportCopyWithImpl<DailyReport>(this as DailyReport, _$identity);

  /// Serializes this DailyReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyReport&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.ordersCompleted, _this.ordersCompleted) || other.ordersCompleted == _this.ordersCompleted)&&(identical(other.productsRevenue, _this.productsRevenue) || other.productsRevenue == _this.productsRevenue)&&(identical(other.deliveryRevenue, _this.deliveryRevenue) || other.deliveryRevenue == _this.deliveryRevenue)&&(identical(other.servicesCompleted, _this.servicesCompleted) || other.servicesCompleted == _this.servicesCompleted)&&(identical(other.servicesRevenue, _this.servicesRevenue) || other.servicesRevenue == _this.servicesRevenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyReport;
  return Object.hash(runtimeType,_this.day,_this.ordersCompleted,_this.productsRevenue,_this.deliveryRevenue,_this.servicesCompleted,_this.servicesRevenue);
}

@override
String toString() {
  final _this = this as DailyReport;
  return 'DailyReport(day: ${_this.day}, ordersCompleted: ${_this.ordersCompleted}, productsRevenue: ${_this.productsRevenue}, deliveryRevenue: ${_this.deliveryRevenue}, servicesCompleted: ${_this.servicesCompleted}, servicesRevenue: ${_this.servicesRevenue})';
}


}

/// @nodoc
abstract mixin class $DailyReportCopyWith<$Res>  {
  factory $DailyReportCopyWith(DailyReport value, $Res Function(DailyReport) _then) = _$DailyReportCopyWithImpl;
@useResult
$Res call({
 DateTime day, int ordersCompleted, int productsRevenue, int deliveryRevenue, int servicesCompleted, int servicesRevenue
});




}
/// @nodoc
class _$DailyReportCopyWithImpl<$Res>
    implements $DailyReportCopyWith<$Res> {
  _$DailyReportCopyWithImpl(this._self, this._then);

  final DailyReport _self;
  final $Res Function(DailyReport) _then;

/// Create a copy of DailyReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? ordersCompleted = null,Object? productsRevenue = null,Object? deliveryRevenue = null,Object? servicesCompleted = null,Object? servicesRevenue = null,}) {
  return _then(DailyReport(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,ordersCompleted: null == ordersCompleted ? _self.ordersCompleted : ordersCompleted // ignore: cast_nullable_to_non_nullable
as int,productsRevenue: null == productsRevenue ? _self.productsRevenue : productsRevenue // ignore: cast_nullable_to_non_nullable
as int,deliveryRevenue: null == deliveryRevenue ? _self.deliveryRevenue : deliveryRevenue // ignore: cast_nullable_to_non_nullable
as int,servicesCompleted: null == servicesCompleted ? _self.servicesCompleted : servicesCompleted // ignore: cast_nullable_to_non_nullable
as int,servicesRevenue: null == servicesRevenue ? _self.servicesRevenue : servicesRevenue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyReport].
extension DailyReportPatterns on DailyReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyReport value)  $default,){
final _that = this;
switch (_that) {
case _DailyReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyReport value)?  $default,){
final _that = this;
switch (_that) {
case _DailyReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  int ordersCompleted,  int productsRevenue,  int deliveryRevenue,  int servicesCompleted,  int servicesRevenue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyReport() when $default != null:
return $default(_that.day,_that.ordersCompleted,_that.productsRevenue,_that.deliveryRevenue,_that.servicesCompleted,_that.servicesRevenue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  int ordersCompleted,  int productsRevenue,  int deliveryRevenue,  int servicesCompleted,  int servicesRevenue)  $default,) {final _that = this;
switch (_that) {
case _DailyReport():
return $default(_that.day,_that.ordersCompleted,_that.productsRevenue,_that.deliveryRevenue,_that.servicesCompleted,_that.servicesRevenue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  int ordersCompleted,  int productsRevenue,  int deliveryRevenue,  int servicesCompleted,  int servicesRevenue)?  $default,) {final _that = this;
switch (_that) {
case _DailyReport() when $default != null:
return $default(_that.day,_that.ordersCompleted,_that.productsRevenue,_that.deliveryRevenue,_that.servicesCompleted,_that.servicesRevenue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyReport extends DailyReport {
  const _DailyReport({required this.day, required this.ordersCompleted, required this.productsRevenue, required this.deliveryRevenue, required this.servicesCompleted, required this.servicesRevenue}): super._();
  factory _DailyReport.fromJson(Map<String, dynamic> json) => _$DailyReportFromJson(json);

@override final  DateTime day;
@override final  int ordersCompleted;
@override final  int productsRevenue;
@override final  int deliveryRevenue;
@override final  int servicesCompleted;
@override final  int servicesRevenue;

/// Create a copy of DailyReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyReportCopyWith<_DailyReport> get copyWith => __$DailyReportCopyWithImpl<_DailyReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyReport&&(identical(other.day, day) || other.day == day)&&(identical(other.ordersCompleted, ordersCompleted) || other.ordersCompleted == ordersCompleted)&&(identical(other.productsRevenue, productsRevenue) || other.productsRevenue == productsRevenue)&&(identical(other.deliveryRevenue, deliveryRevenue) || other.deliveryRevenue == deliveryRevenue)&&(identical(other.servicesCompleted, servicesCompleted) || other.servicesCompleted == servicesCompleted)&&(identical(other.servicesRevenue, servicesRevenue) || other.servicesRevenue == servicesRevenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,day,ordersCompleted,productsRevenue,deliveryRevenue,servicesCompleted,servicesRevenue);
}

@override
String toString() {
    return 'DailyReport(day: $day, ordersCompleted: $ordersCompleted, productsRevenue: $productsRevenue, deliveryRevenue: $deliveryRevenue, servicesCompleted: $servicesCompleted, servicesRevenue: $servicesRevenue)';
}


}

/// @nodoc
abstract mixin class _$DailyReportCopyWith<$Res> implements $DailyReportCopyWith<$Res> {
  factory _$DailyReportCopyWith(_DailyReport value, $Res Function(_DailyReport) _then) = __$DailyReportCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, int ordersCompleted, int productsRevenue, int deliveryRevenue, int servicesCompleted, int servicesRevenue
});




}
/// @nodoc
class __$DailyReportCopyWithImpl<$Res>
    implements _$DailyReportCopyWith<$Res> {
  __$DailyReportCopyWithImpl(this._self, this._then);

  final _DailyReport _self;
  final $Res Function(_DailyReport) _then;

/// Create a copy of DailyReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? ordersCompleted = null,Object? productsRevenue = null,Object? deliveryRevenue = null,Object? servicesCompleted = null,Object? servicesRevenue = null,}) {
  return _then(_DailyReport(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,ordersCompleted: null == ordersCompleted ? _self.ordersCompleted : ordersCompleted // ignore: cast_nullable_to_non_nullable
as int,productsRevenue: null == productsRevenue ? _self.productsRevenue : productsRevenue // ignore: cast_nullable_to_non_nullable
as int,deliveryRevenue: null == deliveryRevenue ? _self.deliveryRevenue : deliveryRevenue // ignore: cast_nullable_to_non_nullable
as int,servicesCompleted: null == servicesCompleted ? _self.servicesCompleted : servicesCompleted // ignore: cast_nullable_to_non_nullable
as int,servicesRevenue: null == servicesRevenue ? _self.servicesRevenue : servicesRevenue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TopItem {

 String get nameAr; String? get nameEn;@JsonKey(readValue: _count) int get count; int get revenue;
/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopItemCopyWith<TopItem> get copyWith => _$TopItemCopyWithImpl<TopItem>(this as TopItem, _$identity);

  /// Serializes this TopItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TopItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopItem&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.revenue, _this.revenue) || other.revenue == _this.revenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TopItem;
  return Object.hash(runtimeType,_this.nameAr,_this.nameEn,_this.count,_this.revenue);
}

@override
String toString() {
  final _this = this as TopItem;
  return 'TopItem(nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, count: ${_this.count}, revenue: ${_this.revenue})';
}


}

/// @nodoc
abstract mixin class $TopItemCopyWith<$Res>  {
  factory $TopItemCopyWith(TopItem value, $Res Function(TopItem) _then) = _$TopItemCopyWithImpl;
@useResult
$Res call({
 String nameAr, String? nameEn,@JsonKey(readValue: _count) int count, int revenue
});




}
/// @nodoc
class _$TopItemCopyWithImpl<$Res>
    implements $TopItemCopyWith<$Res> {
  _$TopItemCopyWithImpl(this._self, this._then);

  final TopItem _self;
  final $Res Function(TopItem) _then;

/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameAr = null,Object? nameEn = freezed,Object? count = null,Object? revenue = null,}) {
  return _then(TopItem(
nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TopItem].
extension TopItemPatterns on TopItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopItem value)  $default,){
final _that = this;
switch (_that) {
case _TopItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopItem value)?  $default,){
final _that = this;
switch (_that) {
case _TopItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nameAr,  String? nameEn, @JsonKey(readValue: _count)  int count,  int revenue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopItem() when $default != null:
return $default(_that.nameAr,_that.nameEn,_that.count,_that.revenue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nameAr,  String? nameEn, @JsonKey(readValue: _count)  int count,  int revenue)  $default,) {final _that = this;
switch (_that) {
case _TopItem():
return $default(_that.nameAr,_that.nameEn,_that.count,_that.revenue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nameAr,  String? nameEn, @JsonKey(readValue: _count)  int count,  int revenue)?  $default,) {final _that = this;
switch (_that) {
case _TopItem() when $default != null:
return $default(_that.nameAr,_that.nameEn,_that.count,_that.revenue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopItem implements TopItem {
  const _TopItem({required this.nameAr, this.nameEn, @JsonKey(readValue: _count) required this.count, required this.revenue});
  factory _TopItem.fromJson(Map<String, dynamic> json) => _$TopItemFromJson(json);

@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey(readValue: _count) final  int count;
@override final  int revenue;

/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopItemCopyWith<_TopItem> get copyWith => __$TopItemCopyWithImpl<_TopItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopItem&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.count, count) || other.count == count)&&(identical(other.revenue, revenue) || other.revenue == revenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nameAr,nameEn,count,revenue);
}

@override
String toString() {
    return 'TopItem(nameAr: $nameAr, nameEn: $nameEn, count: $count, revenue: $revenue)';
}


}

/// @nodoc
abstract mixin class _$TopItemCopyWith<$Res> implements $TopItemCopyWith<$Res> {
  factory _$TopItemCopyWith(_TopItem value, $Res Function(_TopItem) _then) = __$TopItemCopyWithImpl;
@override @useResult
$Res call({
 String nameAr, String? nameEn,@JsonKey(readValue: _count) int count, int revenue
});




}
/// @nodoc
class __$TopItemCopyWithImpl<$Res>
    implements _$TopItemCopyWith<$Res> {
  __$TopItemCopyWithImpl(this._self, this._then);

  final _TopItem _self;
  final $Res Function(_TopItem) _then;

/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameAr = null,Object? nameEn = freezed,Object? count = null,Object? revenue = null,}) {
  return _then(_TopItem(
nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AuditEntry {

 int get id; String get action; String get entityType; String? get entityId; String? get actorId;/// Null once that account is deleted.
 String? get actorName;/// The name of what it was done to, where it has one.
 String? get label;/// The old and the new value of each changed field.
 Map<String, List<Object?>> get changes; DateTime get createdAt;
/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditEntryCopyWith<AuditEntry> get copyWith => _$AuditEntryCopyWithImpl<AuditEntry>(this as AuditEntry, _$identity);

  /// Serializes this AuditEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuditEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.actorId, _this.actorId) || other.actorId == _this.actorId)&&(identical(other.actorName, _this.actorName) || other.actorName == _this.actorName)&&(identical(other.label, _this.label) || other.label == _this.label)&&const DeepCollectionEquality().equals(other.changes, _this.changes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuditEntry;
  return Object.hash(runtimeType,_this.id,_this.action,_this.entityType,_this.entityId,_this.actorId,_this.actorName,_this.label,const DeepCollectionEquality().hash(_this.changes),_this.createdAt);
}

@override
String toString() {
  final _this = this as AuditEntry;
  return 'AuditEntry(id: ${_this.id}, action: ${_this.action}, entityType: ${_this.entityType}, entityId: ${_this.entityId}, actorId: ${_this.actorId}, actorName: ${_this.actorName}, label: ${_this.label}, changes: ${_this.changes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AuditEntryCopyWith<$Res>  {
  factory $AuditEntryCopyWith(AuditEntry value, $Res Function(AuditEntry) _then) = _$AuditEntryCopyWithImpl;
@useResult
$Res call({
 int id, String action, String entityType, String? entityId, String? actorId, String? actorName, String? label, Map<String, List<Object?>> changes, DateTime createdAt
});




}
/// @nodoc
class _$AuditEntryCopyWithImpl<$Res>
    implements $AuditEntryCopyWith<$Res> {
  _$AuditEntryCopyWithImpl(this._self, this._then);

  final AuditEntry _self;
  final $Res Function(AuditEntry) _then;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? action = null,Object? entityType = null,Object? entityId = freezed,Object? actorId = freezed,Object? actorName = freezed,Object? label = freezed,Object? changes = null,Object? createdAt = null,}) {
  return _then(AuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String?,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as Map<String, List<Object?>>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditEntry].
extension AuditEntryPatterns on AuditEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditEntry value)  $default,){
final _that = this;
switch (_that) {
case _AuditEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditEntry value)?  $default,){
final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String action,  String entityType,  String? entityId,  String? actorId,  String? actorName,  String? label,  Map<String, List<Object?>> changes,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
return $default(_that.id,_that.action,_that.entityType,_that.entityId,_that.actorId,_that.actorName,_that.label,_that.changes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String action,  String entityType,  String? entityId,  String? actorId,  String? actorName,  String? label,  Map<String, List<Object?>> changes,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AuditEntry():
return $default(_that.id,_that.action,_that.entityType,_that.entityId,_that.actorId,_that.actorName,_that.label,_that.changes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String action,  String entityType,  String? entityId,  String? actorId,  String? actorName,  String? label,  Map<String, List<Object?>> changes,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
return $default(_that.id,_that.action,_that.entityType,_that.entityId,_that.actorId,_that.actorName,_that.label,_that.changes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditEntry implements AuditEntry {
  const _AuditEntry({required this.id, required this.action, required this.entityType, this.entityId, this.actorId, this.actorName, this.label,  Map<String, List<Object?>> changes = const <String, List<Object?>>{}, required this.createdAt}): _changes = changes;
  factory _AuditEntry.fromJson(Map<String, dynamic> json) => _$AuditEntryFromJson(json);

@override final  int id;
@override final  String action;
@override final  String entityType;
@override final  String? entityId;
@override final  String? actorId;
/// Null once that account is deleted.
@override final  String? actorName;
/// The name of what it was done to, where it has one.
@override final  String? label;
/// The old and the new value of each changed field.
 final  Map<String, List<Object?>> _changes;
/// The old and the new value of each changed field.
@override@JsonKey() Map<String, List<Object?>> get changes {
  if (_changes is EqualUnmodifiableMapView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_changes);
}

@override final  DateTime createdAt;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditEntryCopyWith<_AuditEntry> get copyWith => __$AuditEntryCopyWithImpl<_AuditEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.action, action) || other.action == action)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.changes, _changes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,action,entityType,entityId,actorId,actorName,label,const DeepCollectionEquality().hash(_changes),createdAt);
}

@override
String toString() {
    return 'AuditEntry(id: $id, action: $action, entityType: $entityType, entityId: $entityId, actorId: $actorId, actorName: $actorName, label: $label, changes: $changes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AuditEntryCopyWith<$Res> implements $AuditEntryCopyWith<$Res> {
  factory _$AuditEntryCopyWith(_AuditEntry value, $Res Function(_AuditEntry) _then) = __$AuditEntryCopyWithImpl;
@override @useResult
$Res call({
 int id, String action, String entityType, String? entityId, String? actorId, String? actorName, String? label, Map<String, List<Object?>> changes, DateTime createdAt
});




}
/// @nodoc
class __$AuditEntryCopyWithImpl<$Res>
    implements _$AuditEntryCopyWith<$Res> {
  __$AuditEntryCopyWithImpl(this._self, this._then);

  final _AuditEntry _self;
  final $Res Function(_AuditEntry) _then;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? action = null,Object? entityType = null,Object? entityId = freezed,Object? actorId = freezed,Object? actorName = freezed,Object? label = freezed,Object? changes = null,Object? createdAt = null,}) {
  return _then(_AuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String?,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,changes: null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as Map<String, List<Object?>>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$StaffMember {

 String get userId; String? get fullName; String? get phone; bool get isOwner; bool get isActive; List<StaffArea> get permissions; DateTime? get lastSeenAt;
/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffMemberCopyWith<StaffMember> get copyWith => _$StaffMemberCopyWithImpl<StaffMember>(this as StaffMember, _$identity);

  /// Serializes this StaffMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffMember&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.isOwner, _this.isOwner) || other.isOwner == _this.isOwner)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions)&&(identical(other.lastSeenAt, _this.lastSeenAt) || other.lastSeenAt == _this.lastSeenAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffMember;
  return Object.hash(runtimeType,_this.userId,_this.fullName,_this.phone,_this.isOwner,_this.isActive,const DeepCollectionEquality().hash(_this.permissions),_this.lastSeenAt);
}

@override
String toString() {
  final _this = this as StaffMember;
  return 'StaffMember(userId: ${_this.userId}, fullName: ${_this.fullName}, phone: ${_this.phone}, isOwner: ${_this.isOwner}, isActive: ${_this.isActive}, permissions: ${_this.permissions}, lastSeenAt: ${_this.lastSeenAt})';
}


}

/// @nodoc
abstract mixin class $StaffMemberCopyWith<$Res>  {
  factory $StaffMemberCopyWith(StaffMember value, $Res Function(StaffMember) _then) = _$StaffMemberCopyWithImpl;
@useResult
$Res call({
 String userId, String? fullName, String? phone, bool isOwner, bool isActive, List<StaffArea> permissions, DateTime? lastSeenAt
});




}
/// @nodoc
class _$StaffMemberCopyWithImpl<$Res>
    implements $StaffMemberCopyWith<$Res> {
  _$StaffMemberCopyWithImpl(this._self, this._then);

  final StaffMember _self;
  final $Res Function(StaffMember) _then;

/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? fullName = freezed,Object? phone = freezed,Object? isOwner = null,Object? isActive = null,Object? permissions = null,Object? lastSeenAt = freezed,}) {
  return _then(StaffMember(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<StaffArea>,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffMember].
extension StaffMemberPatterns on StaffMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffMember value)  $default,){
final _that = this;
switch (_that) {
case _StaffMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffMember value)?  $default,){
final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String? fullName,  String? phone,  bool isOwner,  bool isActive,  List<StaffArea> permissions,  DateTime? lastSeenAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
return $default(_that.userId,_that.fullName,_that.phone,_that.isOwner,_that.isActive,_that.permissions,_that.lastSeenAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String? fullName,  String? phone,  bool isOwner,  bool isActive,  List<StaffArea> permissions,  DateTime? lastSeenAt)  $default,) {final _that = this;
switch (_that) {
case _StaffMember():
return $default(_that.userId,_that.fullName,_that.phone,_that.isOwner,_that.isActive,_that.permissions,_that.lastSeenAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String? fullName,  String? phone,  bool isOwner,  bool isActive,  List<StaffArea> permissions,  DateTime? lastSeenAt)?  $default,) {final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
return $default(_that.userId,_that.fullName,_that.phone,_that.isOwner,_that.isActive,_that.permissions,_that.lastSeenAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffMember implements StaffMember {
  const _StaffMember({required this.userId, this.fullName, this.phone, this.isOwner = false, this.isActive = true,  List<StaffArea> permissions = const <StaffArea>[], this.lastSeenAt}): _permissions = permissions;
  factory _StaffMember.fromJson(Map<String, dynamic> json) => _$StaffMemberFromJson(json);

@override final  String userId;
@override final  String? fullName;
@override final  String? phone;
@override@JsonKey() final  bool isOwner;
@override@JsonKey() final  bool isActive;
 final  List<StaffArea> _permissions;
@override@JsonKey() List<StaffArea> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

@override final  DateTime? lastSeenAt;

/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffMemberCopyWith<_StaffMember> get copyWith => __$StaffMemberCopyWithImpl<_StaffMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffMember&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&const DeepCollectionEquality().equals(other.permissions, _permissions)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,fullName,phone,isOwner,isActive,const DeepCollectionEquality().hash(_permissions),lastSeenAt);
}

@override
String toString() {
    return 'StaffMember(userId: $userId, fullName: $fullName, phone: $phone, isOwner: $isOwner, isActive: $isActive, permissions: $permissions, lastSeenAt: $lastSeenAt)';
}


}

/// @nodoc
abstract mixin class _$StaffMemberCopyWith<$Res> implements $StaffMemberCopyWith<$Res> {
  factory _$StaffMemberCopyWith(_StaffMember value, $Res Function(_StaffMember) _then) = __$StaffMemberCopyWithImpl;
@override @useResult
$Res call({
 String userId, String? fullName, String? phone, bool isOwner, bool isActive, List<StaffArea> permissions, DateTime? lastSeenAt
});




}
/// @nodoc
class __$StaffMemberCopyWithImpl<$Res>
    implements _$StaffMemberCopyWith<$Res> {
  __$StaffMemberCopyWithImpl(this._self, this._then);

  final _StaffMember _self;
  final $Res Function(_StaffMember) _then;

/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? fullName = freezed,Object? phone = freezed,Object? isOwner = null,Object? isActive = null,Object? permissions = null,Object? lastSeenAt = freezed,}) {
  return _then(_StaffMember(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<StaffArea>,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$AccountSession {

 String get id; String get device; String? get ip; DateTime get startedAt; DateTime get lastSeenAt; bool get isCurrent;
/// Create a copy of AccountSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSessionCopyWith<AccountSession> get copyWith => _$AccountSessionCopyWithImpl<AccountSession>(this as AccountSession, _$identity);

  /// Serializes this AccountSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.device, _this.device) || other.device == _this.device)&&(identical(other.ip, _this.ip) || other.ip == _this.ip)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.lastSeenAt, _this.lastSeenAt) || other.lastSeenAt == _this.lastSeenAt)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountSession;
  return Object.hash(runtimeType,_this.id,_this.device,_this.ip,_this.startedAt,_this.lastSeenAt,_this.isCurrent);
}

@override
String toString() {
  final _this = this as AccountSession;
  return 'AccountSession(id: ${_this.id}, device: ${_this.device}, ip: ${_this.ip}, startedAt: ${_this.startedAt}, lastSeenAt: ${_this.lastSeenAt}, isCurrent: ${_this.isCurrent})';
}


}

/// @nodoc
abstract mixin class $AccountSessionCopyWith<$Res>  {
  factory $AccountSessionCopyWith(AccountSession value, $Res Function(AccountSession) _then) = _$AccountSessionCopyWithImpl;
@useResult
$Res call({
 String id, String device, String? ip, DateTime startedAt, DateTime lastSeenAt, bool isCurrent
});




}
/// @nodoc
class _$AccountSessionCopyWithImpl<$Res>
    implements $AccountSessionCopyWith<$Res> {
  _$AccountSessionCopyWithImpl(this._self, this._then);

  final AccountSession _self;
  final $Res Function(AccountSession) _then;

/// Create a copy of AccountSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? device = null,Object? ip = freezed,Object? startedAt = null,Object? lastSeenAt = null,Object? isCurrent = null,}) {
  return _then(AccountSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String?,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenAt: null == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountSession].
extension AccountSessionPatterns on AccountSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountSession value)  $default,){
final _that = this;
switch (_that) {
case _AccountSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountSession value)?  $default,){
final _that = this;
switch (_that) {
case _AccountSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String device,  String? ip,  DateTime startedAt,  DateTime lastSeenAt,  bool isCurrent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountSession() when $default != null:
return $default(_that.id,_that.device,_that.ip,_that.startedAt,_that.lastSeenAt,_that.isCurrent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String device,  String? ip,  DateTime startedAt,  DateTime lastSeenAt,  bool isCurrent)  $default,) {final _that = this;
switch (_that) {
case _AccountSession():
return $default(_that.id,_that.device,_that.ip,_that.startedAt,_that.lastSeenAt,_that.isCurrent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String device,  String? ip,  DateTime startedAt,  DateTime lastSeenAt,  bool isCurrent)?  $default,) {final _that = this;
switch (_that) {
case _AccountSession() when $default != null:
return $default(_that.id,_that.device,_that.ip,_that.startedAt,_that.lastSeenAt,_that.isCurrent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountSession implements AccountSession {
  const _AccountSession({required this.id, required this.device, this.ip, required this.startedAt, required this.lastSeenAt, this.isCurrent = false});
  factory _AccountSession.fromJson(Map<String, dynamic> json) => _$AccountSessionFromJson(json);

@override final  String id;
@override final  String device;
@override final  String? ip;
@override final  DateTime startedAt;
@override final  DateTime lastSeenAt;
@override@JsonKey() final  bool isCurrent;

/// Create a copy of AccountSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountSessionCopyWith<_AccountSession> get copyWith => __$AccountSessionCopyWithImpl<_AccountSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountSession&&(identical(other.id, id) || other.id == id)&&(identical(other.device, device) || other.device == device)&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,device,ip,startedAt,lastSeenAt,isCurrent);
}

@override
String toString() {
    return 'AccountSession(id: $id, device: $device, ip: $ip, startedAt: $startedAt, lastSeenAt: $lastSeenAt, isCurrent: $isCurrent)';
}


}

/// @nodoc
abstract mixin class _$AccountSessionCopyWith<$Res> implements $AccountSessionCopyWith<$Res> {
  factory _$AccountSessionCopyWith(_AccountSession value, $Res Function(_AccountSession) _then) = __$AccountSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, String device, String? ip, DateTime startedAt, DateTime lastSeenAt, bool isCurrent
});




}
/// @nodoc
class __$AccountSessionCopyWithImpl<$Res>
    implements _$AccountSessionCopyWith<$Res> {
  __$AccountSessionCopyWithImpl(this._self, this._then);

  final _AccountSession _self;
  final $Res Function(_AccountSession) _then;

/// Create a copy of AccountSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? device = null,Object? ip = freezed,Object? startedAt = null,Object? lastSeenAt = null,Object? isCurrent = null,}) {
  return _then(_AccountSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String?,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenAt: null == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PushAttempt {

 int get attempt; PushState get status; String? get errorCode;
/// Create a copy of PushAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushAttemptCopyWith<PushAttempt> get copyWith => _$PushAttemptCopyWithImpl<PushAttempt>(this as PushAttempt, _$identity);

  /// Serializes this PushAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushAttempt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushAttempt&&(identical(other.attempt, _this.attempt) || other.attempt == _this.attempt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushAttempt;
  return Object.hash(runtimeType,_this.attempt,_this.status,_this.errorCode);
}

@override
String toString() {
  final _this = this as PushAttempt;
  return 'PushAttempt(attempt: ${_this.attempt}, status: ${_this.status}, errorCode: ${_this.errorCode})';
}


}

/// @nodoc
abstract mixin class $PushAttemptCopyWith<$Res>  {
  factory $PushAttemptCopyWith(PushAttempt value, $Res Function(PushAttempt) _then) = _$PushAttemptCopyWithImpl;
@useResult
$Res call({
 int attempt, PushState status, String? errorCode
});




}
/// @nodoc
class _$PushAttemptCopyWithImpl<$Res>
    implements $PushAttemptCopyWith<$Res> {
  _$PushAttemptCopyWithImpl(this._self, this._then);

  final PushAttempt _self;
  final $Res Function(PushAttempt) _then;

/// Create a copy of PushAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attempt = null,Object? status = null,Object? errorCode = freezed,}) {
  return _then(PushAttempt(
attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PushState,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PushAttempt].
extension PushAttemptPatterns on PushAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushAttempt value)  $default,){
final _that = this;
switch (_that) {
case _PushAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _PushAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int attempt,  PushState status,  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushAttempt() when $default != null:
return $default(_that.attempt,_that.status,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int attempt,  PushState status,  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _PushAttempt():
return $default(_that.attempt,_that.status,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int attempt,  PushState status,  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _PushAttempt() when $default != null:
return $default(_that.attempt,_that.status,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushAttempt implements PushAttempt {
  const _PushAttempt({required this.attempt, required this.status, this.errorCode});
  factory _PushAttempt.fromJson(Map<String, dynamic> json) => _$PushAttemptFromJson(json);

@override final  int attempt;
@override final  PushState status;
@override final  String? errorCode;

/// Create a copy of PushAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushAttemptCopyWith<_PushAttempt> get copyWith => __$PushAttemptCopyWithImpl<_PushAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushAttempt&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,attempt,status,errorCode);
}

@override
String toString() {
    return 'PushAttempt(attempt: $attempt, status: $status, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$PushAttemptCopyWith<$Res> implements $PushAttemptCopyWith<$Res> {
  factory _$PushAttemptCopyWith(_PushAttempt value, $Res Function(_PushAttempt) _then) = __$PushAttemptCopyWithImpl;
@override @useResult
$Res call({
 int attempt, PushState status, String? errorCode
});




}
/// @nodoc
class __$PushAttemptCopyWithImpl<$Res>
    implements _$PushAttemptCopyWith<$Res> {
  __$PushAttemptCopyWithImpl(this._self, this._then);

  final _PushAttempt _self;
  final $Res Function(_PushAttempt) _then;

/// Create a copy of PushAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attempt = null,Object? status = null,Object? errorCode = freezed,}) {
  return _then(_PushAttempt(
attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PushState,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SentNotification {

 String get id; NotificationType get type; String get titleAr; String get titleEn; String get bodyAr; String get bodyEn; DateTime get createdAt;@JsonKey(name: 'profiles') Profile? get customer;@JsonKey(name: 'notification_logs') List<PushAttempt> get attempts;
/// Create a copy of SentNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentNotificationCopyWith<SentNotification> get copyWith => _$SentNotificationCopyWithImpl<SentNotification>(this as SentNotification, _$identity);

  /// Serializes this SentNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SentNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SentNotification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.titleAr, _this.titleAr) || other.titleAr == _this.titleAr)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.bodyAr, _this.bodyAr) || other.bodyAr == _this.bodyAr)&&(identical(other.bodyEn, _this.bodyEn) || other.bodyEn == _this.bodyEn)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.customer, _this.customer) || other.customer == _this.customer)&&const DeepCollectionEquality().equals(other.attempts, _this.attempts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SentNotification;
  return Object.hash(runtimeType,_this.id,_this.type,_this.titleAr,_this.titleEn,_this.bodyAr,_this.bodyEn,_this.createdAt,_this.customer,const DeepCollectionEquality().hash(_this.attempts));
}

@override
String toString() {
  final _this = this as SentNotification;
  return 'SentNotification(id: ${_this.id}, type: ${_this.type}, titleAr: ${_this.titleAr}, titleEn: ${_this.titleEn}, bodyAr: ${_this.bodyAr}, bodyEn: ${_this.bodyEn}, createdAt: ${_this.createdAt}, customer: ${_this.customer}, attempts: ${_this.attempts})';
}


}

/// @nodoc
abstract mixin class $SentNotificationCopyWith<$Res>  {
  factory $SentNotificationCopyWith(SentNotification value, $Res Function(SentNotification) _then) = _$SentNotificationCopyWithImpl;
@useResult
$Res call({
 String id, NotificationType type, String titleAr, String titleEn, String bodyAr, String bodyEn, DateTime createdAt,@JsonKey(name: 'profiles') Profile? customer,@JsonKey(name: 'notification_logs') List<PushAttempt> attempts
});


$ProfileCopyWith<$Res>? get customer;

}
/// @nodoc
class _$SentNotificationCopyWithImpl<$Res>
    implements $SentNotificationCopyWith<$Res> {
  _$SentNotificationCopyWithImpl(this._self, this._then);

  final SentNotification _self;
  final $Res Function(SentNotification) _then;

/// Create a copy of SentNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? titleAr = null,Object? titleEn = null,Object? bodyAr = null,Object? bodyEn = null,Object? createdAt = null,Object? customer = freezed,Object? attempts = null,}) {
  return _then(SentNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,bodyAr: null == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<PushAttempt>,
  ));
}
/// Create a copy of SentNotification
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


/// Adds pattern-matching-related methods to [SentNotification].
extension SentNotificationPatterns on SentNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SentNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SentNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SentNotification value)  $default,){
final _that = this;
switch (_that) {
case _SentNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SentNotification value)?  $default,){
final _that = this;
switch (_that) {
case _SentNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  NotificationType type,  String titleAr,  String titleEn,  String bodyAr,  String bodyEn,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(name: 'notification_logs')  List<PushAttempt> attempts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SentNotification() when $default != null:
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.createdAt,_that.customer,_that.attempts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  NotificationType type,  String titleAr,  String titleEn,  String bodyAr,  String bodyEn,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(name: 'notification_logs')  List<PushAttempt> attempts)  $default,) {final _that = this;
switch (_that) {
case _SentNotification():
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.createdAt,_that.customer,_that.attempts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  NotificationType type,  String titleAr,  String titleEn,  String bodyAr,  String bodyEn,  DateTime createdAt, @JsonKey(name: 'profiles')  Profile? customer, @JsonKey(name: 'notification_logs')  List<PushAttempt> attempts)?  $default,) {final _that = this;
switch (_that) {
case _SentNotification() when $default != null:
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.createdAt,_that.customer,_that.attempts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SentNotification implements SentNotification {
  const _SentNotification({required this.id, required this.type, required this.titleAr, required this.titleEn, required this.bodyAr, required this.bodyEn, required this.createdAt, @JsonKey(name: 'profiles') this.customer, @JsonKey(name: 'notification_logs')  List<PushAttempt> attempts = const <PushAttempt>[]}): _attempts = attempts;
  factory _SentNotification.fromJson(Map<String, dynamic> json) => _$SentNotificationFromJson(json);

@override final  String id;
@override final  NotificationType type;
@override final  String titleAr;
@override final  String titleEn;
@override final  String bodyAr;
@override final  String bodyEn;
@override final  DateTime createdAt;
@override@JsonKey(name: 'profiles') final  Profile? customer;
 final  List<PushAttempt> _attempts;
@override@JsonKey(name: 'notification_logs') List<PushAttempt> get attempts {
  if (_attempts is EqualUnmodifiableListView) return _attempts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attempts);
}


/// Create a copy of SentNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentNotificationCopyWith<_SentNotification> get copyWith => __$SentNotificationCopyWithImpl<_SentNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SentNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SentNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.bodyAr, bodyAr) || other.bodyAr == bodyAr)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&const DeepCollectionEquality().equals(other.attempts, _attempts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,titleAr,titleEn,bodyAr,bodyEn,createdAt,customer,const DeepCollectionEquality().hash(_attempts));
}

@override
String toString() {
    return 'SentNotification(id: $id, type: $type, titleAr: $titleAr, titleEn: $titleEn, bodyAr: $bodyAr, bodyEn: $bodyEn, createdAt: $createdAt, customer: $customer, attempts: $attempts)';
}


}

/// @nodoc
abstract mixin class _$SentNotificationCopyWith<$Res> implements $SentNotificationCopyWith<$Res> {
  factory _$SentNotificationCopyWith(_SentNotification value, $Res Function(_SentNotification) _then) = __$SentNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id, NotificationType type, String titleAr, String titleEn, String bodyAr, String bodyEn, DateTime createdAt,@JsonKey(name: 'profiles') Profile? customer,@JsonKey(name: 'notification_logs') List<PushAttempt> attempts
});


@override $ProfileCopyWith<$Res>? get customer;

}
/// @nodoc
class __$SentNotificationCopyWithImpl<$Res>
    implements _$SentNotificationCopyWith<$Res> {
  __$SentNotificationCopyWithImpl(this._self, this._then);

  final _SentNotification _self;
  final $Res Function(_SentNotification) _then;

/// Create a copy of SentNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? titleAr = null,Object? titleEn = null,Object? bodyAr = null,Object? bodyEn = null,Object? createdAt = null,Object? customer = freezed,Object? attempts = null,}) {
  return _then(_SentNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,bodyAr: null == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Profile?,attempts: null == attempts ? _self._attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<PushAttempt>,
  ));
}

/// Create a copy of SentNotification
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
mixin _$Audience {

 AudienceGroup get to; String? get makeId; LevelId? get level; int? get days; List<String>? get ids;
/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceCopyWith<Audience> get copyWith => _$AudienceCopyWithImpl<Audience>(this as Audience, _$identity);

  /// Serializes this Audience to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Audience;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Audience&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.makeId, _this.makeId) || other.makeId == _this.makeId)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.days, _this.days) || other.days == _this.days)&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Audience;
  return Object.hash(runtimeType,_this.to,_this.makeId,_this.level,_this.days,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as Audience;
  return 'Audience(to: ${_this.to}, makeId: ${_this.makeId}, level: ${_this.level}, days: ${_this.days}, ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $AudienceCopyWith<$Res>  {
  factory $AudienceCopyWith(Audience value, $Res Function(Audience) _then) = _$AudienceCopyWithImpl;
@useResult
$Res call({
 AudienceGroup to, String? makeId, LevelId? level, int? days, List<String>? ids
});




}
/// @nodoc
class _$AudienceCopyWithImpl<$Res>
    implements $AudienceCopyWith<$Res> {
  _$AudienceCopyWithImpl(this._self, this._then);

  final Audience _self;
  final $Res Function(Audience) _then;

/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? to = null,Object? makeId = freezed,Object? level = freezed,Object? days = freezed,Object? ids = freezed,}) {
  return _then(Audience(
to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as AudienceGroup,makeId: freezed == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LevelId?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,ids: freezed == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Audience].
extension AudiencePatterns on Audience {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Audience value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Audience() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Audience value)  $default,){
final _that = this;
switch (_that) {
case _Audience():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Audience value)?  $default,){
final _that = this;
switch (_that) {
case _Audience() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudienceGroup to,  String? makeId,  LevelId? level,  int? days,  List<String>? ids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Audience() when $default != null:
return $default(_that.to,_that.makeId,_that.level,_that.days,_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudienceGroup to,  String? makeId,  LevelId? level,  int? days,  List<String>? ids)  $default,) {final _that = this;
switch (_that) {
case _Audience():
return $default(_that.to,_that.makeId,_that.level,_that.days,_that.ids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudienceGroup to,  String? makeId,  LevelId? level,  int? days,  List<String>? ids)?  $default,) {final _that = this;
switch (_that) {
case _Audience() when $default != null:
return $default(_that.to,_that.makeId,_that.level,_that.days,_that.ids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Audience implements Audience {
  const _Audience({required this.to, this.makeId, this.level, this.days,  List<String>? ids}): _ids = ids;
  factory _Audience.fromJson(Map<String, dynamic> json) => _$AudienceFromJson(json);

@override final  AudienceGroup to;
@override final  String? makeId;
@override final  LevelId? level;
@override final  int? days;
 final  List<String>? _ids;
@override List<String>? get ids {
  final value = _ids;
  if (value == null) return null;
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceCopyWith<_Audience> get copyWith => __$AudienceCopyWithImpl<_Audience>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudienceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Audience&&(identical(other.to, to) || other.to == to)&&(identical(other.makeId, makeId) || other.makeId == makeId)&&(identical(other.level, level) || other.level == level)&&(identical(other.days, days) || other.days == days)&&const DeepCollectionEquality().equals(other.ids, _ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,to,makeId,level,days,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'Audience(to: $to, makeId: $makeId, level: $level, days: $days, ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$AudienceCopyWith<$Res> implements $AudienceCopyWith<$Res> {
  factory _$AudienceCopyWith(_Audience value, $Res Function(_Audience) _then) = __$AudienceCopyWithImpl;
@override @useResult
$Res call({
 AudienceGroup to, String? makeId, LevelId? level, int? days, List<String>? ids
});




}
/// @nodoc
class __$AudienceCopyWithImpl<$Res>
    implements _$AudienceCopyWith<$Res> {
  __$AudienceCopyWithImpl(this._self, this._then);

  final _Audience _self;
  final $Res Function(_Audience) _then;

/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? to = null,Object? makeId = freezed,Object? level = freezed,Object? days = freezed,Object? ids = freezed,}) {
  return _then(_Audience(
to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as AudienceGroup,makeId: freezed == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LevelId?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,ids: freezed == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$BroadcastPreview {

 int get count; int get notAgreed;
/// Create a copy of BroadcastPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastPreviewCopyWith<BroadcastPreview> get copyWith => _$BroadcastPreviewCopyWithImpl<BroadcastPreview>(this as BroadcastPreview, _$identity);

  /// Serializes this BroadcastPreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BroadcastPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastPreview&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.notAgreed, _this.notAgreed) || other.notAgreed == _this.notAgreed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BroadcastPreview;
  return Object.hash(runtimeType,_this.count,_this.notAgreed);
}

@override
String toString() {
  final _this = this as BroadcastPreview;
  return 'BroadcastPreview(count: ${_this.count}, notAgreed: ${_this.notAgreed})';
}


}

/// @nodoc
abstract mixin class $BroadcastPreviewCopyWith<$Res>  {
  factory $BroadcastPreviewCopyWith(BroadcastPreview value, $Res Function(BroadcastPreview) _then) = _$BroadcastPreviewCopyWithImpl;
@useResult
$Res call({
 int count, int notAgreed
});




}
/// @nodoc
class _$BroadcastPreviewCopyWithImpl<$Res>
    implements $BroadcastPreviewCopyWith<$Res> {
  _$BroadcastPreviewCopyWithImpl(this._self, this._then);

  final BroadcastPreview _self;
  final $Res Function(BroadcastPreview) _then;

/// Create a copy of BroadcastPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? notAgreed = null,}) {
  return _then(BroadcastPreview(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,notAgreed: null == notAgreed ? _self.notAgreed : notAgreed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BroadcastPreview].
extension BroadcastPreviewPatterns on BroadcastPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BroadcastPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BroadcastPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BroadcastPreview value)  $default,){
final _that = this;
switch (_that) {
case _BroadcastPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BroadcastPreview value)?  $default,){
final _that = this;
switch (_that) {
case _BroadcastPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int notAgreed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BroadcastPreview() when $default != null:
return $default(_that.count,_that.notAgreed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int notAgreed)  $default,) {final _that = this;
switch (_that) {
case _BroadcastPreview():
return $default(_that.count,_that.notAgreed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int notAgreed)?  $default,) {final _that = this;
switch (_that) {
case _BroadcastPreview() when $default != null:
return $default(_that.count,_that.notAgreed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BroadcastPreview implements BroadcastPreview {
  const _BroadcastPreview({required this.count, required this.notAgreed});
  factory _BroadcastPreview.fromJson(Map<String, dynamic> json) => _$BroadcastPreviewFromJson(json);

@override final  int count;
@override final  int notAgreed;

/// Create a copy of BroadcastPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BroadcastPreviewCopyWith<_BroadcastPreview> get copyWith => __$BroadcastPreviewCopyWithImpl<_BroadcastPreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BroadcastPreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BroadcastPreview&&(identical(other.count, count) || other.count == count)&&(identical(other.notAgreed, notAgreed) || other.notAgreed == notAgreed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,notAgreed);
}

@override
String toString() {
    return 'BroadcastPreview(count: $count, notAgreed: $notAgreed)';
}


}

/// @nodoc
abstract mixin class _$BroadcastPreviewCopyWith<$Res> implements $BroadcastPreviewCopyWith<$Res> {
  factory _$BroadcastPreviewCopyWith(_BroadcastPreview value, $Res Function(_BroadcastPreview) _then) = __$BroadcastPreviewCopyWithImpl;
@override @useResult
$Res call({
 int count, int notAgreed
});




}
/// @nodoc
class __$BroadcastPreviewCopyWithImpl<$Res>
    implements _$BroadcastPreviewCopyWith<$Res> {
  __$BroadcastPreviewCopyWithImpl(this._self, this._then);

  final _BroadcastPreview _self;
  final $Res Function(_BroadcastPreview) _then;

/// Create a copy of BroadcastPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? notAgreed = null,}) {
  return _then(_BroadcastPreview(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,notAgreed: null == notAgreed ? _self.notAgreed : notAgreed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Broadcast {

 String get id; BroadcastKind get kind; String get title; String get body; Audience get audience; int get recipients; int get readCount; DateTime get createdAt;
/// Create a copy of Broadcast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastCopyWith<Broadcast> get copyWith => _$BroadcastCopyWithImpl<Broadcast>(this as Broadcast, _$identity);

  /// Serializes this Broadcast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Broadcast;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Broadcast&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.recipients, _this.recipients) || other.recipients == _this.recipients)&&(identical(other.readCount, _this.readCount) || other.readCount == _this.readCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Broadcast;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.title,_this.body,_this.audience,_this.recipients,_this.readCount,_this.createdAt);
}

@override
String toString() {
  final _this = this as Broadcast;
  return 'Broadcast(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, body: ${_this.body}, audience: ${_this.audience}, recipients: ${_this.recipients}, readCount: ${_this.readCount}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $BroadcastCopyWith<$Res>  {
  factory $BroadcastCopyWith(Broadcast value, $Res Function(Broadcast) _then) = _$BroadcastCopyWithImpl;
@useResult
$Res call({
 String id, BroadcastKind kind, String title, String body, Audience audience, int recipients, int readCount, DateTime createdAt
});


$AudienceCopyWith<$Res> get audience;

}
/// @nodoc
class _$BroadcastCopyWithImpl<$Res>
    implements $BroadcastCopyWith<$Res> {
  _$BroadcastCopyWithImpl(this._self, this._then);

  final Broadcast _self;
  final $Res Function(Broadcast) _then;

/// Create a copy of Broadcast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? body = null,Object? audience = null,Object? recipients = null,Object? readCount = null,Object? createdAt = null,}) {
  return _then(Broadcast(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as BroadcastKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as Audience,recipients: null == recipients ? _self.recipients : recipients // ignore: cast_nullable_to_non_nullable
as int,readCount: null == readCount ? _self.readCount : readCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Broadcast
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceCopyWith<$Res> get audience {
  
  return $AudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// Adds pattern-matching-related methods to [Broadcast].
extension BroadcastPatterns on Broadcast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Broadcast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Broadcast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Broadcast value)  $default,){
final _that = this;
switch (_that) {
case _Broadcast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Broadcast value)?  $default,){
final _that = this;
switch (_that) {
case _Broadcast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  BroadcastKind kind,  String title,  String body,  Audience audience,  int recipients,  int readCount,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Broadcast() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.body,_that.audience,_that.recipients,_that.readCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  BroadcastKind kind,  String title,  String body,  Audience audience,  int recipients,  int readCount,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Broadcast():
return $default(_that.id,_that.kind,_that.title,_that.body,_that.audience,_that.recipients,_that.readCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  BroadcastKind kind,  String title,  String body,  Audience audience,  int recipients,  int readCount,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Broadcast() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.body,_that.audience,_that.recipients,_that.readCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Broadcast implements Broadcast {
  const _Broadcast({required this.id, required this.kind, required this.title, required this.body, required this.audience, required this.recipients, required this.readCount, required this.createdAt});
  factory _Broadcast.fromJson(Map<String, dynamic> json) => _$BroadcastFromJson(json);

@override final  String id;
@override final  BroadcastKind kind;
@override final  String title;
@override final  String body;
@override final  Audience audience;
@override final  int recipients;
@override final  int readCount;
@override final  DateTime createdAt;

/// Create a copy of Broadcast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BroadcastCopyWith<_Broadcast> get copyWith => __$BroadcastCopyWithImpl<_Broadcast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BroadcastToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Broadcast&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.recipients, recipients) || other.recipients == recipients)&&(identical(other.readCount, readCount) || other.readCount == readCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,title,body,audience,recipients,readCount,createdAt);
}

@override
String toString() {
    return 'Broadcast(id: $id, kind: $kind, title: $title, body: $body, audience: $audience, recipients: $recipients, readCount: $readCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BroadcastCopyWith<$Res> implements $BroadcastCopyWith<$Res> {
  factory _$BroadcastCopyWith(_Broadcast value, $Res Function(_Broadcast) _then) = __$BroadcastCopyWithImpl;
@override @useResult
$Res call({
 String id, BroadcastKind kind, String title, String body, Audience audience, int recipients, int readCount, DateTime createdAt
});


@override $AudienceCopyWith<$Res> get audience;

}
/// @nodoc
class __$BroadcastCopyWithImpl<$Res>
    implements _$BroadcastCopyWith<$Res> {
  __$BroadcastCopyWithImpl(this._self, this._then);

  final _Broadcast _self;
  final $Res Function(_Broadcast) _then;

/// Create a copy of Broadcast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? body = null,Object? audience = null,Object? recipients = null,Object? readCount = null,Object? createdAt = null,}) {
  return _then(_Broadcast(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as BroadcastKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as Audience,recipients: null == recipients ? _self.recipients : recipients // ignore: cast_nullable_to_non_nullable
as int,readCount: null == readCount ? _self.readCount : readCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Broadcast
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceCopyWith<$Res> get audience {
  
  return $AudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}

// dart format on
