// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogImage {

 String get id; String get storagePath; int get sortOrder;
/// Create a copy of CatalogImage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogImageCopyWith<CatalogImage> get copyWith => _$CatalogImageCopyWithImpl<CatalogImage>(this as CatalogImage, _$identity);

  /// Serializes this CatalogImage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogImage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogImage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.storagePath, _this.storagePath) || other.storagePath == _this.storagePath)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogImage;
  return Object.hash(runtimeType,_this.id,_this.storagePath,_this.sortOrder);
}

@override
String toString() {
  final _this = this as CatalogImage;
  return 'CatalogImage(id: ${_this.id}, storagePath: ${_this.storagePath}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $CatalogImageCopyWith<$Res>  {
  factory $CatalogImageCopyWith(CatalogImage value, $Res Function(CatalogImage) _then) = _$CatalogImageCopyWithImpl;
@useResult
$Res call({
 String id, String storagePath, int sortOrder
});




}
/// @nodoc
class _$CatalogImageCopyWithImpl<$Res>
    implements $CatalogImageCopyWith<$Res> {
  _$CatalogImageCopyWithImpl(this._self, this._then);

  final CatalogImage _self;
  final $Res Function(CatalogImage) _then;

/// Create a copy of CatalogImage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? storagePath = null,Object? sortOrder = null,}) {
  return _then(CatalogImage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogImage].
extension CatalogImagePatterns on CatalogImage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogImage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogImage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogImage value)  $default,){
final _that = this;
switch (_that) {
case _CatalogImage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogImage value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogImage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String storagePath,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogImage() when $default != null:
return $default(_that.id,_that.storagePath,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String storagePath,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _CatalogImage():
return $default(_that.id,_that.storagePath,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String storagePath,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _CatalogImage() when $default != null:
return $default(_that.id,_that.storagePath,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogImage implements CatalogImage {
  const _CatalogImage({required this.id, required this.storagePath, this.sortOrder = 0});
  factory _CatalogImage.fromJson(Map<String, dynamic> json) => _$CatalogImageFromJson(json);

@override final  String id;
@override final  String storagePath;
@override@JsonKey() final  int sortOrder;

/// Create a copy of CatalogImage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogImageCopyWith<_CatalogImage> get copyWith => __$CatalogImageCopyWithImpl<_CatalogImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogImageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogImage&&(identical(other.id, id) || other.id == id)&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,storagePath,sortOrder);
}

@override
String toString() {
    return 'CatalogImage(id: $id, storagePath: $storagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$CatalogImageCopyWith<$Res> implements $CatalogImageCopyWith<$Res> {
  factory _$CatalogImageCopyWith(_CatalogImage value, $Res Function(_CatalogImage) _then) = __$CatalogImageCopyWithImpl;
@override @useResult
$Res call({
 String id, String storagePath, int sortOrder
});




}
/// @nodoc
class __$CatalogImageCopyWithImpl<$Res>
    implements _$CatalogImageCopyWith<$Res> {
  __$CatalogImageCopyWithImpl(this._self, this._then);

  final _CatalogImage _self;
  final $Res Function(_CatalogImage) _then;

/// Create a copy of CatalogImage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? storagePath = null,Object? sortOrder = null,}) {
  return _then(_CatalogImage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ServiceCategory {

 String get id; String get code; String get nameAr; String? get nameEn; int get sortOrder; bool get isActive;
/// Create a copy of ServiceCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceCategoryCopyWith<ServiceCategory> get copyWith => _$ServiceCategoryCopyWithImpl<ServiceCategory>(this as ServiceCategory, _$identity);

  /// Serializes this ServiceCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServiceCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServiceCategory;
  return Object.hash(runtimeType,_this.id,_this.code,_this.nameAr,_this.nameEn,_this.sortOrder,_this.isActive);
}

@override
String toString() {
  final _this = this as ServiceCategory;
  return 'ServiceCategory(id: ${_this.id}, code: ${_this.code}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, sortOrder: ${_this.sortOrder}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $ServiceCategoryCopyWith<$Res>  {
  factory $ServiceCategoryCopyWith(ServiceCategory value, $Res Function(ServiceCategory) _then) = _$ServiceCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String code, String nameAr, String? nameEn, int sortOrder, bool isActive
});




}
/// @nodoc
class _$ServiceCategoryCopyWithImpl<$Res>
    implements $ServiceCategoryCopyWith<$Res> {
  _$ServiceCategoryCopyWithImpl(this._self, this._then);

  final ServiceCategory _self;
  final $Res Function(ServiceCategory) _then;

/// Create a copy of ServiceCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? nameAr = null,Object? nameEn = freezed,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(ServiceCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceCategory].
extension ServiceCategoryPatterns on ServiceCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceCategory value)  $default,){
final _that = this;
switch (_that) {
case _ServiceCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceCategory value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String nameAr,  String? nameEn,  int sortOrder,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceCategory() when $default != null:
return $default(_that.id,_that.code,_that.nameAr,_that.nameEn,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String nameAr,  String? nameEn,  int sortOrder,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _ServiceCategory():
return $default(_that.id,_that.code,_that.nameAr,_that.nameEn,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String nameAr,  String? nameEn,  int sortOrder,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _ServiceCategory() when $default != null:
return $default(_that.id,_that.code,_that.nameAr,_that.nameEn,_that.sortOrder,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceCategory implements ServiceCategory {
  const _ServiceCategory({required this.id, required this.code, required this.nameAr, this.nameEn, this.sortOrder = 0, this.isActive = true});
  factory _ServiceCategory.fromJson(Map<String, dynamic> json) => _$ServiceCategoryFromJson(json);

@override final  String id;
@override final  String code;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool isActive;

/// Create a copy of ServiceCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceCategoryCopyWith<_ServiceCategory> get copyWith => __$ServiceCategoryCopyWithImpl<_ServiceCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,nameAr,nameEn,sortOrder,isActive);
}

@override
String toString() {
    return 'ServiceCategory(id: $id, code: $code, nameAr: $nameAr, nameEn: $nameEn, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$ServiceCategoryCopyWith<$Res> implements $ServiceCategoryCopyWith<$Res> {
  factory _$ServiceCategoryCopyWith(_ServiceCategory value, $Res Function(_ServiceCategory) _then) = __$ServiceCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String nameAr, String? nameEn, int sortOrder, bool isActive
});




}
/// @nodoc
class __$ServiceCategoryCopyWithImpl<$Res>
    implements _$ServiceCategoryCopyWith<$Res> {
  __$ServiceCategoryCopyWithImpl(this._self, this._then);

  final _ServiceCategory _self;
  final $Res Function(_ServiceCategory) _then;

/// Create a copy of ServiceCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? nameAr = null,Object? nameEn = freezed,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_ServiceCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CarService {

 String get id; String get categoryId; String get nameAr; String? get nameEn; String get descriptionAr; String? get descriptionEn; int get price;/// What it cost before the discount, if there is one.
 int? get oldPrice;/// When the old price returns by itself.
 DateTime? get discountEndsAt; bool get priceIsStarting; int get durationMinutes; bool get countsForLoyalty; bool get isBookable; bool get isActive; int get sortOrder;/// Kept by the server.
@JsonKey(includeToJson: false) int get likesCount;@JsonKey(includeToJson: false) int get commentsCount;/// Whether customers may comment, unless comments are closed everywhere.
@JsonKey(includeToJson: false) bool get commentsOpen;@JsonKey(name: 'service_images') List<CatalogImage> get images;
/// Create a copy of CarService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarServiceCopyWith<CarService> get copyWith => _$CarServiceCopyWithImpl<CarService>(this as CarService, _$identity);

  /// Serializes this CarService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CarService;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarService&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.descriptionAr, _this.descriptionAr) || other.descriptionAr == _this.descriptionAr)&&(identical(other.descriptionEn, _this.descriptionEn) || other.descriptionEn == _this.descriptionEn)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.discountEndsAt, _this.discountEndsAt) || other.discountEndsAt == _this.discountEndsAt)&&(identical(other.priceIsStarting, _this.priceIsStarting) || other.priceIsStarting == _this.priceIsStarting)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.countsForLoyalty, _this.countsForLoyalty) || other.countsForLoyalty == _this.countsForLoyalty)&&(identical(other.isBookable, _this.isBookable) || other.isBookable == _this.isBookable)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.likesCount, _this.likesCount) || other.likesCount == _this.likesCount)&&(identical(other.commentsCount, _this.commentsCount) || other.commentsCount == _this.commentsCount)&&(identical(other.commentsOpen, _this.commentsOpen) || other.commentsOpen == _this.commentsOpen)&&const DeepCollectionEquality().equals(other.images, _this.images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CarService;
  return Object.hashAll([runtimeType,_this.id,_this.categoryId,_this.nameAr,_this.nameEn,_this.descriptionAr,_this.descriptionEn,_this.price,_this.oldPrice,_this.discountEndsAt,_this.priceIsStarting,_this.durationMinutes,_this.countsForLoyalty,_this.isBookable,_this.isActive,_this.sortOrder,_this.likesCount,_this.commentsCount,_this.commentsOpen,const DeepCollectionEquality().hash(_this.images)]);
}

@override
String toString() {
  final _this = this as CarService;
  return 'CarService(id: ${_this.id}, categoryId: ${_this.categoryId}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, descriptionAr: ${_this.descriptionAr}, descriptionEn: ${_this.descriptionEn}, price: ${_this.price}, oldPrice: ${_this.oldPrice}, discountEndsAt: ${_this.discountEndsAt}, priceIsStarting: ${_this.priceIsStarting}, durationMinutes: ${_this.durationMinutes}, countsForLoyalty: ${_this.countsForLoyalty}, isBookable: ${_this.isBookable}, isActive: ${_this.isActive}, sortOrder: ${_this.sortOrder}, likesCount: ${_this.likesCount}, commentsCount: ${_this.commentsCount}, commentsOpen: ${_this.commentsOpen}, images: ${_this.images})';
}


}

/// @nodoc
abstract mixin class $CarServiceCopyWith<$Res>  {
  factory $CarServiceCopyWith(CarService value, $Res Function(CarService) _then) = _$CarServiceCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String nameAr, String? nameEn, String descriptionAr, String? descriptionEn, int price, int? oldPrice, DateTime? discountEndsAt, bool priceIsStarting, int durationMinutes, bool countsForLoyalty, bool isBookable, bool isActive, int sortOrder,@JsonKey(includeToJson: false) int likesCount,@JsonKey(includeToJson: false) int commentsCount,@JsonKey(includeToJson: false) bool commentsOpen,@JsonKey(name: 'service_images') List<CatalogImage> images
});




}
/// @nodoc
class _$CarServiceCopyWithImpl<$Res>
    implements $CarServiceCopyWith<$Res> {
  _$CarServiceCopyWithImpl(this._self, this._then);

  final CarService _self;
  final $Res Function(CarService) _then;

/// Create a copy of CarService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? nameAr = null,Object? nameEn = freezed,Object? descriptionAr = null,Object? descriptionEn = freezed,Object? price = null,Object? oldPrice = freezed,Object? discountEndsAt = freezed,Object? priceIsStarting = null,Object? durationMinutes = null,Object? countsForLoyalty = null,Object? isBookable = null,Object? isActive = null,Object? sortOrder = null,Object? likesCount = null,Object? commentsCount = null,Object? commentsOpen = null,Object? images = null,}) {
  return _then(CarService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,descriptionAr: null == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String,descriptionEn: freezed == descriptionEn ? _self.descriptionEn : descriptionEn // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as int?,discountEndsAt: freezed == discountEndsAt ? _self.discountEndsAt : discountEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,priceIsStarting: null == priceIsStarting ? _self.priceIsStarting : priceIsStarting // ignore: cast_nullable_to_non_nullable
as bool,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,countsForLoyalty: null == countsForLoyalty ? _self.countsForLoyalty : countsForLoyalty // ignore: cast_nullable_to_non_nullable
as bool,isBookable: null == isBookable ? _self.isBookable : isBookable // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,commentsOpen: null == commentsOpen ? _self.commentsOpen : commentsOpen // ignore: cast_nullable_to_non_nullable
as bool,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<CatalogImage>,
  ));
}

}


/// Adds pattern-matching-related methods to [CarService].
extension CarServicePatterns on CarService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarService value)  $default,){
final _that = this;
switch (_that) {
case _CarService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarService value)?  $default,){
final _that = this;
switch (_that) {
case _CarService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String nameAr,  String? nameEn,  String descriptionAr,  String? descriptionEn,  int price,  int? oldPrice,  DateTime? discountEndsAt,  bool priceIsStarting,  int durationMinutes,  bool countsForLoyalty,  bool isBookable,  bool isActive,  int sortOrder, @JsonKey(includeToJson: false)  int likesCount, @JsonKey(includeToJson: false)  int commentsCount, @JsonKey(includeToJson: false)  bool commentsOpen, @JsonKey(name: 'service_images')  List<CatalogImage> images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarService() when $default != null:
return $default(_that.id,_that.categoryId,_that.nameAr,_that.nameEn,_that.descriptionAr,_that.descriptionEn,_that.price,_that.oldPrice,_that.discountEndsAt,_that.priceIsStarting,_that.durationMinutes,_that.countsForLoyalty,_that.isBookable,_that.isActive,_that.sortOrder,_that.likesCount,_that.commentsCount,_that.commentsOpen,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String nameAr,  String? nameEn,  String descriptionAr,  String? descriptionEn,  int price,  int? oldPrice,  DateTime? discountEndsAt,  bool priceIsStarting,  int durationMinutes,  bool countsForLoyalty,  bool isBookable,  bool isActive,  int sortOrder, @JsonKey(includeToJson: false)  int likesCount, @JsonKey(includeToJson: false)  int commentsCount, @JsonKey(includeToJson: false)  bool commentsOpen, @JsonKey(name: 'service_images')  List<CatalogImage> images)  $default,) {final _that = this;
switch (_that) {
case _CarService():
return $default(_that.id,_that.categoryId,_that.nameAr,_that.nameEn,_that.descriptionAr,_that.descriptionEn,_that.price,_that.oldPrice,_that.discountEndsAt,_that.priceIsStarting,_that.durationMinutes,_that.countsForLoyalty,_that.isBookable,_that.isActive,_that.sortOrder,_that.likesCount,_that.commentsCount,_that.commentsOpen,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String nameAr,  String? nameEn,  String descriptionAr,  String? descriptionEn,  int price,  int? oldPrice,  DateTime? discountEndsAt,  bool priceIsStarting,  int durationMinutes,  bool countsForLoyalty,  bool isBookable,  bool isActive,  int sortOrder, @JsonKey(includeToJson: false)  int likesCount, @JsonKey(includeToJson: false)  int commentsCount, @JsonKey(includeToJson: false)  bool commentsOpen, @JsonKey(name: 'service_images')  List<CatalogImage> images)?  $default,) {final _that = this;
switch (_that) {
case _CarService() when $default != null:
return $default(_that.id,_that.categoryId,_that.nameAr,_that.nameEn,_that.descriptionAr,_that.descriptionEn,_that.price,_that.oldPrice,_that.discountEndsAt,_that.priceIsStarting,_that.durationMinutes,_that.countsForLoyalty,_that.isBookable,_that.isActive,_that.sortOrder,_that.likesCount,_that.commentsCount,_that.commentsOpen,_that.images);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CarService implements CarService {
  const _CarService({required this.id, required this.categoryId, required this.nameAr, this.nameEn, this.descriptionAr = '', this.descriptionEn, required this.price, this.oldPrice, this.discountEndsAt, this.priceIsStarting = false, required this.durationMinutes, this.countsForLoyalty = false, this.isBookable = true, this.isActive = true, this.sortOrder = 0, @JsonKey(includeToJson: false) this.likesCount = 0, @JsonKey(includeToJson: false) this.commentsCount = 0, @JsonKey(includeToJson: false) this.commentsOpen = true, @JsonKey(name: 'service_images')  List<CatalogImage> images = const <CatalogImage>[]}): _images = images;
  factory _CarService.fromJson(Map<String, dynamic> json) => _$CarServiceFromJson(json);

@override final  String id;
@override final  String categoryId;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  String descriptionAr;
@override final  String? descriptionEn;
@override final  int price;
/// What it cost before the discount, if there is one.
@override final  int? oldPrice;
/// When the old price returns by itself.
@override final  DateTime? discountEndsAt;
@override@JsonKey() final  bool priceIsStarting;
@override final  int durationMinutes;
@override@JsonKey() final  bool countsForLoyalty;
@override@JsonKey() final  bool isBookable;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int sortOrder;
/// Kept by the server.
@override@JsonKey(includeToJson: false) final  int likesCount;
@override@JsonKey(includeToJson: false) final  int commentsCount;
/// Whether customers may comment, unless comments are closed everywhere.
@override@JsonKey(includeToJson: false) final  bool commentsOpen;
 final  List<CatalogImage> _images;
@override@JsonKey(name: 'service_images') List<CatalogImage> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}


/// Create a copy of CarService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarServiceCopyWith<_CarService> get copyWith => __$CarServiceCopyWithImpl<_CarService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CarServiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarService&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.descriptionAr, descriptionAr) || other.descriptionAr == descriptionAr)&&(identical(other.descriptionEn, descriptionEn) || other.descriptionEn == descriptionEn)&&(identical(other.price, price) || other.price == price)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.discountEndsAt, discountEndsAt) || other.discountEndsAt == discountEndsAt)&&(identical(other.priceIsStarting, priceIsStarting) || other.priceIsStarting == priceIsStarting)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.countsForLoyalty, countsForLoyalty) || other.countsForLoyalty == countsForLoyalty)&&(identical(other.isBookable, isBookable) || other.isBookable == isBookable)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.commentsCount, commentsCount) || other.commentsCount == commentsCount)&&(identical(other.commentsOpen, commentsOpen) || other.commentsOpen == commentsOpen)&&const DeepCollectionEquality().equals(other.images, _images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,categoryId,nameAr,nameEn,descriptionAr,descriptionEn,price,oldPrice,discountEndsAt,priceIsStarting,durationMinutes,countsForLoyalty,isBookable,isActive,sortOrder,likesCount,commentsCount,commentsOpen,const DeepCollectionEquality().hash(_images)]);
}

@override
String toString() {
    return 'CarService(id: $id, categoryId: $categoryId, nameAr: $nameAr, nameEn: $nameEn, descriptionAr: $descriptionAr, descriptionEn: $descriptionEn, price: $price, oldPrice: $oldPrice, discountEndsAt: $discountEndsAt, priceIsStarting: $priceIsStarting, durationMinutes: $durationMinutes, countsForLoyalty: $countsForLoyalty, isBookable: $isBookable, isActive: $isActive, sortOrder: $sortOrder, likesCount: $likesCount, commentsCount: $commentsCount, commentsOpen: $commentsOpen, images: $images)';
}


}

/// @nodoc
abstract mixin class _$CarServiceCopyWith<$Res> implements $CarServiceCopyWith<$Res> {
  factory _$CarServiceCopyWith(_CarService value, $Res Function(_CarService) _then) = __$CarServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String nameAr, String? nameEn, String descriptionAr, String? descriptionEn, int price, int? oldPrice, DateTime? discountEndsAt, bool priceIsStarting, int durationMinutes, bool countsForLoyalty, bool isBookable, bool isActive, int sortOrder,@JsonKey(includeToJson: false) int likesCount,@JsonKey(includeToJson: false) int commentsCount,@JsonKey(includeToJson: false) bool commentsOpen,@JsonKey(name: 'service_images') List<CatalogImage> images
});




}
/// @nodoc
class __$CarServiceCopyWithImpl<$Res>
    implements _$CarServiceCopyWith<$Res> {
  __$CarServiceCopyWithImpl(this._self, this._then);

  final _CarService _self;
  final $Res Function(_CarService) _then;

/// Create a copy of CarService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? nameAr = null,Object? nameEn = freezed,Object? descriptionAr = null,Object? descriptionEn = freezed,Object? price = null,Object? oldPrice = freezed,Object? discountEndsAt = freezed,Object? priceIsStarting = null,Object? durationMinutes = null,Object? countsForLoyalty = null,Object? isBookable = null,Object? isActive = null,Object? sortOrder = null,Object? likesCount = null,Object? commentsCount = null,Object? commentsOpen = null,Object? images = null,}) {
  return _then(_CarService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,descriptionAr: null == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String,descriptionEn: freezed == descriptionEn ? _self.descriptionEn : descriptionEn // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as int?,discountEndsAt: freezed == discountEndsAt ? _self.discountEndsAt : discountEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,priceIsStarting: null == priceIsStarting ? _self.priceIsStarting : priceIsStarting // ignore: cast_nullable_to_non_nullable
as bool,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,countsForLoyalty: null == countsForLoyalty ? _self.countsForLoyalty : countsForLoyalty // ignore: cast_nullable_to_non_nullable
as bool,isBookable: null == isBookable ? _self.isBookable : isBookable // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,commentsOpen: null == commentsOpen ? _self.commentsOpen : commentsOpen // ignore: cast_nullable_to_non_nullable
as bool,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<CatalogImage>,
  ));
}


}


/// @nodoc
mixin _$ProductCategory {

 String get id; String get nameAr; String? get nameEn; int get sortOrder; bool get isActive;
/// Create a copy of ProductCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCategoryCopyWith<ProductCategory> get copyWith => _$ProductCategoryCopyWithImpl<ProductCategory>(this as ProductCategory, _$identity);

  /// Serializes this ProductCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductCategory;
  return Object.hash(runtimeType,_this.id,_this.nameAr,_this.nameEn,_this.sortOrder,_this.isActive);
}

@override
String toString() {
  final _this = this as ProductCategory;
  return 'ProductCategory(id: ${_this.id}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, sortOrder: ${_this.sortOrder}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $ProductCategoryCopyWith<$Res>  {
  factory $ProductCategoryCopyWith(ProductCategory value, $Res Function(ProductCategory) _then) = _$ProductCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String nameAr, String? nameEn, int sortOrder, bool isActive
});




}
/// @nodoc
class _$ProductCategoryCopyWithImpl<$Res>
    implements $ProductCategoryCopyWith<$Res> {
  _$ProductCategoryCopyWithImpl(this._self, this._then);

  final ProductCategory _self;
  final $Res Function(ProductCategory) _then;

/// Create a copy of ProductCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(ProductCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductCategory].
extension ProductCategoryPatterns on ProductCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCategory value)  $default,){
final _that = this;
switch (_that) {
case _ProductCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCategory value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameAr,  String? nameEn,  int sortOrder,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCategory() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameAr,  String? nameEn,  int sortOrder,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _ProductCategory():
return $default(_that.id,_that.nameAr,_that.nameEn,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameAr,  String? nameEn,  int sortOrder,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _ProductCategory() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.sortOrder,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductCategory implements ProductCategory {
  const _ProductCategory({required this.id, required this.nameAr, this.nameEn, this.sortOrder = 0, this.isActive = true});
  factory _ProductCategory.fromJson(Map<String, dynamic> json) => _$ProductCategoryFromJson(json);

@override final  String id;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool isActive;

/// Create a copy of ProductCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCategoryCopyWith<_ProductCategory> get copyWith => __$ProductCategoryCopyWithImpl<_ProductCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr,nameEn,sortOrder,isActive);
}

@override
String toString() {
    return 'ProductCategory(id: $id, nameAr: $nameAr, nameEn: $nameEn, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$ProductCategoryCopyWith<$Res> implements $ProductCategoryCopyWith<$Res> {
  factory _$ProductCategoryCopyWith(_ProductCategory value, $Res Function(_ProductCategory) _then) = __$ProductCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameAr, String? nameEn, int sortOrder, bool isActive
});




}
/// @nodoc
class __$ProductCategoryCopyWithImpl<$Res>
    implements _$ProductCategoryCopyWith<$Res> {
  __$ProductCategoryCopyWithImpl(this._self, this._then);

  final _ProductCategory _self;
  final $Res Function(_ProductCategory) _then;

/// Create a copy of ProductCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_ProductCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ProductSpec {

 String get labelAr; String get valueAr; String? get labelEn; String? get valueEn;
/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSpecCopyWith<ProductSpec> get copyWith => _$ProductSpecCopyWithImpl<ProductSpec>(this as ProductSpec, _$identity);

  /// Serializes this ProductSpec to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSpec&&(identical(other.labelAr, _this.labelAr) || other.labelAr == _this.labelAr)&&(identical(other.valueAr, _this.valueAr) || other.valueAr == _this.valueAr)&&(identical(other.labelEn, _this.labelEn) || other.labelEn == _this.labelEn)&&(identical(other.valueEn, _this.valueEn) || other.valueEn == _this.valueEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductSpec;
  return Object.hash(runtimeType,_this.labelAr,_this.valueAr,_this.labelEn,_this.valueEn);
}

@override
String toString() {
  final _this = this as ProductSpec;
  return 'ProductSpec(labelAr: ${_this.labelAr}, valueAr: ${_this.valueAr}, labelEn: ${_this.labelEn}, valueEn: ${_this.valueEn})';
}


}

/// @nodoc
abstract mixin class $ProductSpecCopyWith<$Res>  {
  factory $ProductSpecCopyWith(ProductSpec value, $Res Function(ProductSpec) _then) = _$ProductSpecCopyWithImpl;
@useResult
$Res call({
 String labelAr, String valueAr, String? labelEn, String? valueEn
});




}
/// @nodoc
class _$ProductSpecCopyWithImpl<$Res>
    implements $ProductSpecCopyWith<$Res> {
  _$ProductSpecCopyWithImpl(this._self, this._then);

  final ProductSpec _self;
  final $Res Function(ProductSpec) _then;

/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? labelAr = null,Object? valueAr = null,Object? labelEn = freezed,Object? valueEn = freezed,}) {
  return _then(ProductSpec(
labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,valueAr: null == valueAr ? _self.valueAr : valueAr // ignore: cast_nullable_to_non_nullable
as String,labelEn: freezed == labelEn ? _self.labelEn : labelEn // ignore: cast_nullable_to_non_nullable
as String?,valueEn: freezed == valueEn ? _self.valueEn : valueEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSpec].
extension ProductSpecPatterns on ProductSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSpec value)  $default,){
final _that = this;
switch (_that) {
case _ProductSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSpec value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String labelAr,  String valueAr,  String? labelEn,  String? valueEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
return $default(_that.labelAr,_that.valueAr,_that.labelEn,_that.valueEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String labelAr,  String valueAr,  String? labelEn,  String? valueEn)  $default,) {final _that = this;
switch (_that) {
case _ProductSpec():
return $default(_that.labelAr,_that.valueAr,_that.labelEn,_that.valueEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String labelAr,  String valueAr,  String? labelEn,  String? valueEn)?  $default,) {final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
return $default(_that.labelAr,_that.valueAr,_that.labelEn,_that.valueEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSpec implements ProductSpec {
  const _ProductSpec({required this.labelAr, required this.valueAr, this.labelEn, this.valueEn});
  factory _ProductSpec.fromJson(Map<String, dynamic> json) => _$ProductSpecFromJson(json);

@override final  String labelAr;
@override final  String valueAr;
@override final  String? labelEn;
@override final  String? valueEn;

/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSpecCopyWith<_ProductSpec> get copyWith => __$ProductSpecCopyWithImpl<_ProductSpec>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSpecToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSpec&&(identical(other.labelAr, labelAr) || other.labelAr == labelAr)&&(identical(other.valueAr, valueAr) || other.valueAr == valueAr)&&(identical(other.labelEn, labelEn) || other.labelEn == labelEn)&&(identical(other.valueEn, valueEn) || other.valueEn == valueEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,labelAr,valueAr,labelEn,valueEn);
}

@override
String toString() {
    return 'ProductSpec(labelAr: $labelAr, valueAr: $valueAr, labelEn: $labelEn, valueEn: $valueEn)';
}


}

/// @nodoc
abstract mixin class _$ProductSpecCopyWith<$Res> implements $ProductSpecCopyWith<$Res> {
  factory _$ProductSpecCopyWith(_ProductSpec value, $Res Function(_ProductSpec) _then) = __$ProductSpecCopyWithImpl;
@override @useResult
$Res call({
 String labelAr, String valueAr, String? labelEn, String? valueEn
});




}
/// @nodoc
class __$ProductSpecCopyWithImpl<$Res>
    implements _$ProductSpecCopyWith<$Res> {
  __$ProductSpecCopyWithImpl(this._self, this._then);

  final _ProductSpec _self;
  final $Res Function(_ProductSpec) _then;

/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? labelAr = null,Object? valueAr = null,Object? labelEn = freezed,Object? valueEn = freezed,}) {
  return _then(_ProductSpec(
labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,valueAr: null == valueAr ? _self.valueAr : valueAr // ignore: cast_nullable_to_non_nullable
as String,labelEn: freezed == labelEn ? _self.labelEn : labelEn // ignore: cast_nullable_to_non_nullable
as String?,valueEn: freezed == valueEn ? _self.valueEn : valueEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VehicleFit {

 String get makeId; String? get modelId; int? get yearFrom; int? get yearTo;
/// Create a copy of VehicleFit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleFitCopyWith<VehicleFit> get copyWith => _$VehicleFitCopyWithImpl<VehicleFit>(this as VehicleFit, _$identity);

  /// Serializes this VehicleFit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VehicleFit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleFit&&(identical(other.makeId, _this.makeId) || other.makeId == _this.makeId)&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.yearFrom, _this.yearFrom) || other.yearFrom == _this.yearFrom)&&(identical(other.yearTo, _this.yearTo) || other.yearTo == _this.yearTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleFit;
  return Object.hash(runtimeType,_this.makeId,_this.modelId,_this.yearFrom,_this.yearTo);
}

@override
String toString() {
  final _this = this as VehicleFit;
  return 'VehicleFit(makeId: ${_this.makeId}, modelId: ${_this.modelId}, yearFrom: ${_this.yearFrom}, yearTo: ${_this.yearTo})';
}


}

/// @nodoc
abstract mixin class $VehicleFitCopyWith<$Res>  {
  factory $VehicleFitCopyWith(VehicleFit value, $Res Function(VehicleFit) _then) = _$VehicleFitCopyWithImpl;
@useResult
$Res call({
 String makeId, String? modelId, int? yearFrom, int? yearTo
});




}
/// @nodoc
class _$VehicleFitCopyWithImpl<$Res>
    implements $VehicleFitCopyWith<$Res> {
  _$VehicleFitCopyWithImpl(this._self, this._then);

  final VehicleFit _self;
  final $Res Function(VehicleFit) _then;

/// Create a copy of VehicleFit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? makeId = null,Object? modelId = freezed,Object? yearFrom = freezed,Object? yearTo = freezed,}) {
  return _then(VehicleFit(
makeId: null == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,yearFrom: freezed == yearFrom ? _self.yearFrom : yearFrom // ignore: cast_nullable_to_non_nullable
as int?,yearTo: freezed == yearTo ? _self.yearTo : yearTo // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [VehicleFit].
extension VehicleFitPatterns on VehicleFit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleFit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleFit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleFit value)  $default,){
final _that = this;
switch (_that) {
case _VehicleFit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleFit value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleFit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String makeId,  String? modelId,  int? yearFrom,  int? yearTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleFit() when $default != null:
return $default(_that.makeId,_that.modelId,_that.yearFrom,_that.yearTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String makeId,  String? modelId,  int? yearFrom,  int? yearTo)  $default,) {final _that = this;
switch (_that) {
case _VehicleFit():
return $default(_that.makeId,_that.modelId,_that.yearFrom,_that.yearTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String makeId,  String? modelId,  int? yearFrom,  int? yearTo)?  $default,) {final _that = this;
switch (_that) {
case _VehicleFit() when $default != null:
return $default(_that.makeId,_that.modelId,_that.yearFrom,_that.yearTo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VehicleFit implements VehicleFit {
  const _VehicleFit({required this.makeId, this.modelId, this.yearFrom, this.yearTo});
  factory _VehicleFit.fromJson(Map<String, dynamic> json) => _$VehicleFitFromJson(json);

@override final  String makeId;
@override final  String? modelId;
@override final  int? yearFrom;
@override final  int? yearTo;

/// Create a copy of VehicleFit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleFitCopyWith<_VehicleFit> get copyWith => __$VehicleFitCopyWithImpl<_VehicleFit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleFitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleFit&&(identical(other.makeId, makeId) || other.makeId == makeId)&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.yearFrom, yearFrom) || other.yearFrom == yearFrom)&&(identical(other.yearTo, yearTo) || other.yearTo == yearTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,makeId,modelId,yearFrom,yearTo);
}

@override
String toString() {
    return 'VehicleFit(makeId: $makeId, modelId: $modelId, yearFrom: $yearFrom, yearTo: $yearTo)';
}


}

/// @nodoc
abstract mixin class _$VehicleFitCopyWith<$Res> implements $VehicleFitCopyWith<$Res> {
  factory _$VehicleFitCopyWith(_VehicleFit value, $Res Function(_VehicleFit) _then) = __$VehicleFitCopyWithImpl;
@override @useResult
$Res call({
 String makeId, String? modelId, int? yearFrom, int? yearTo
});




}
/// @nodoc
class __$VehicleFitCopyWithImpl<$Res>
    implements _$VehicleFitCopyWith<$Res> {
  __$VehicleFitCopyWithImpl(this._self, this._then);

  final _VehicleFit _self;
  final $Res Function(_VehicleFit) _then;

/// Create a copy of VehicleFit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? makeId = null,Object? modelId = freezed,Object? yearFrom = freezed,Object? yearTo = freezed,}) {
  return _then(_VehicleFit(
makeId: null == makeId ? _self.makeId : makeId // ignore: cast_nullable_to_non_nullable
as String,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,yearFrom: freezed == yearFrom ? _self.yearFrom : yearFrom // ignore: cast_nullable_to_non_nullable
as int?,yearTo: freezed == yearTo ? _self.yearTo : yearTo // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$Product {

 String get id; String get categoryId; String get nameAr; String? get nameEn; String get descriptionAr; String? get descriptionEn; int get price;/// What it cost before the discount, if there is one.
 int? get oldPrice;/// When the old price returns by itself.
 DateTime? get discountEndsAt; List<ProductSpec> get specs; bool get fitsAllVehicles; bool get isFeatured; bool get isActive; bool get isInStock;/// Kept by the server.
@JsonKey(includeToJson: false) int get likesCount;@JsonKey(includeToJson: false) int get commentsCount;/// Whether customers may comment, unless comments are closed everywhere.
@JsonKey(includeToJson: false) bool get commentsOpen;@JsonKey(name: 'product_images') List<CatalogImage> get images;@JsonKey(name: 'product_vehicle_compatibility') List<VehicleFit> get fits;
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCopyWith<Product> get copyWith => _$ProductCopyWithImpl<Product>(this as Product, _$identity);

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Product;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Product&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.descriptionAr, _this.descriptionAr) || other.descriptionAr == _this.descriptionAr)&&(identical(other.descriptionEn, _this.descriptionEn) || other.descriptionEn == _this.descriptionEn)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.discountEndsAt, _this.discountEndsAt) || other.discountEndsAt == _this.discountEndsAt)&&const DeepCollectionEquality().equals(other.specs, _this.specs)&&(identical(other.fitsAllVehicles, _this.fitsAllVehicles) || other.fitsAllVehicles == _this.fitsAllVehicles)&&(identical(other.isFeatured, _this.isFeatured) || other.isFeatured == _this.isFeatured)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.isInStock, _this.isInStock) || other.isInStock == _this.isInStock)&&(identical(other.likesCount, _this.likesCount) || other.likesCount == _this.likesCount)&&(identical(other.commentsCount, _this.commentsCount) || other.commentsCount == _this.commentsCount)&&(identical(other.commentsOpen, _this.commentsOpen) || other.commentsOpen == _this.commentsOpen)&&const DeepCollectionEquality().equals(other.images, _this.images)&&const DeepCollectionEquality().equals(other.fits, _this.fits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Product;
  return Object.hashAll([runtimeType,_this.id,_this.categoryId,_this.nameAr,_this.nameEn,_this.descriptionAr,_this.descriptionEn,_this.price,_this.oldPrice,_this.discountEndsAt,const DeepCollectionEquality().hash(_this.specs),_this.fitsAllVehicles,_this.isFeatured,_this.isActive,_this.isInStock,_this.likesCount,_this.commentsCount,_this.commentsOpen,const DeepCollectionEquality().hash(_this.images),const DeepCollectionEquality().hash(_this.fits)]);
}

@override
String toString() {
  final _this = this as Product;
  return 'Product(id: ${_this.id}, categoryId: ${_this.categoryId}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, descriptionAr: ${_this.descriptionAr}, descriptionEn: ${_this.descriptionEn}, price: ${_this.price}, oldPrice: ${_this.oldPrice}, discountEndsAt: ${_this.discountEndsAt}, specs: ${_this.specs}, fitsAllVehicles: ${_this.fitsAllVehicles}, isFeatured: ${_this.isFeatured}, isActive: ${_this.isActive}, isInStock: ${_this.isInStock}, likesCount: ${_this.likesCount}, commentsCount: ${_this.commentsCount}, commentsOpen: ${_this.commentsOpen}, images: ${_this.images}, fits: ${_this.fits})';
}


}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res>  {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) = _$ProductCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String nameAr, String? nameEn, String descriptionAr, String? descriptionEn, int price, int? oldPrice, DateTime? discountEndsAt, List<ProductSpec> specs, bool fitsAllVehicles, bool isFeatured, bool isActive, bool isInStock,@JsonKey(includeToJson: false) int likesCount,@JsonKey(includeToJson: false) int commentsCount,@JsonKey(includeToJson: false) bool commentsOpen,@JsonKey(name: 'product_images') List<CatalogImage> images,@JsonKey(name: 'product_vehicle_compatibility') List<VehicleFit> fits
});




}
/// @nodoc
class _$ProductCopyWithImpl<$Res>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? nameAr = null,Object? nameEn = freezed,Object? descriptionAr = null,Object? descriptionEn = freezed,Object? price = null,Object? oldPrice = freezed,Object? discountEndsAt = freezed,Object? specs = null,Object? fitsAllVehicles = null,Object? isFeatured = null,Object? isActive = null,Object? isInStock = null,Object? likesCount = null,Object? commentsCount = null,Object? commentsOpen = null,Object? images = null,Object? fits = null,}) {
  return _then(Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,descriptionAr: null == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String,descriptionEn: freezed == descriptionEn ? _self.descriptionEn : descriptionEn // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as int?,discountEndsAt: freezed == discountEndsAt ? _self.discountEndsAt : discountEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,specs: null == specs ? _self.specs : specs // ignore: cast_nullable_to_non_nullable
as List<ProductSpec>,fitsAllVehicles: null == fitsAllVehicles ? _self.fitsAllVehicles : fitsAllVehicles // ignore: cast_nullable_to_non_nullable
as bool,isFeatured: null == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isInStock: null == isInStock ? _self.isInStock : isInStock // ignore: cast_nullable_to_non_nullable
as bool,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,commentsOpen: null == commentsOpen ? _self.commentsOpen : commentsOpen // ignore: cast_nullable_to_non_nullable
as bool,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<CatalogImage>,fits: null == fits ? _self.fits : fits // ignore: cast_nullable_to_non_nullable
as List<VehicleFit>,
  ));
}

}


/// Adds pattern-matching-related methods to [Product].
extension ProductPatterns on Product {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Product value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Product value)  $default,){
final _that = this;
switch (_that) {
case _Product():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Product value)?  $default,){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String nameAr,  String? nameEn,  String descriptionAr,  String? descriptionEn,  int price,  int? oldPrice,  DateTime? discountEndsAt,  List<ProductSpec> specs,  bool fitsAllVehicles,  bool isFeatured,  bool isActive,  bool isInStock, @JsonKey(includeToJson: false)  int likesCount, @JsonKey(includeToJson: false)  int commentsCount, @JsonKey(includeToJson: false)  bool commentsOpen, @JsonKey(name: 'product_images')  List<CatalogImage> images, @JsonKey(name: 'product_vehicle_compatibility')  List<VehicleFit> fits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.categoryId,_that.nameAr,_that.nameEn,_that.descriptionAr,_that.descriptionEn,_that.price,_that.oldPrice,_that.discountEndsAt,_that.specs,_that.fitsAllVehicles,_that.isFeatured,_that.isActive,_that.isInStock,_that.likesCount,_that.commentsCount,_that.commentsOpen,_that.images,_that.fits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String nameAr,  String? nameEn,  String descriptionAr,  String? descriptionEn,  int price,  int? oldPrice,  DateTime? discountEndsAt,  List<ProductSpec> specs,  bool fitsAllVehicles,  bool isFeatured,  bool isActive,  bool isInStock, @JsonKey(includeToJson: false)  int likesCount, @JsonKey(includeToJson: false)  int commentsCount, @JsonKey(includeToJson: false)  bool commentsOpen, @JsonKey(name: 'product_images')  List<CatalogImage> images, @JsonKey(name: 'product_vehicle_compatibility')  List<VehicleFit> fits)  $default,) {final _that = this;
switch (_that) {
case _Product():
return $default(_that.id,_that.categoryId,_that.nameAr,_that.nameEn,_that.descriptionAr,_that.descriptionEn,_that.price,_that.oldPrice,_that.discountEndsAt,_that.specs,_that.fitsAllVehicles,_that.isFeatured,_that.isActive,_that.isInStock,_that.likesCount,_that.commentsCount,_that.commentsOpen,_that.images,_that.fits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String nameAr,  String? nameEn,  String descriptionAr,  String? descriptionEn,  int price,  int? oldPrice,  DateTime? discountEndsAt,  List<ProductSpec> specs,  bool fitsAllVehicles,  bool isFeatured,  bool isActive,  bool isInStock, @JsonKey(includeToJson: false)  int likesCount, @JsonKey(includeToJson: false)  int commentsCount, @JsonKey(includeToJson: false)  bool commentsOpen, @JsonKey(name: 'product_images')  List<CatalogImage> images, @JsonKey(name: 'product_vehicle_compatibility')  List<VehicleFit> fits)?  $default,) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.categoryId,_that.nameAr,_that.nameEn,_that.descriptionAr,_that.descriptionEn,_that.price,_that.oldPrice,_that.discountEndsAt,_that.specs,_that.fitsAllVehicles,_that.isFeatured,_that.isActive,_that.isInStock,_that.likesCount,_that.commentsCount,_that.commentsOpen,_that.images,_that.fits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Product extends Product {
  const _Product({required this.id, required this.categoryId, required this.nameAr, this.nameEn, this.descriptionAr = '', this.descriptionEn, required this.price, this.oldPrice, this.discountEndsAt,  List<ProductSpec> specs = const <ProductSpec>[], this.fitsAllVehicles = false, this.isFeatured = false, this.isActive = true, this.isInStock = false, @JsonKey(includeToJson: false) this.likesCount = 0, @JsonKey(includeToJson: false) this.commentsCount = 0, @JsonKey(includeToJson: false) this.commentsOpen = true, @JsonKey(name: 'product_images')  List<CatalogImage> images = const <CatalogImage>[], @JsonKey(name: 'product_vehicle_compatibility')  List<VehicleFit> fits = const <VehicleFit>[]}): _specs = specs,_images = images,_fits = fits,super._();
  factory _Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

@override final  String id;
@override final  String categoryId;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  String descriptionAr;
@override final  String? descriptionEn;
@override final  int price;
/// What it cost before the discount, if there is one.
@override final  int? oldPrice;
/// When the old price returns by itself.
@override final  DateTime? discountEndsAt;
 final  List<ProductSpec> _specs;
@override@JsonKey() List<ProductSpec> get specs {
  if (_specs is EqualUnmodifiableListView) return _specs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specs);
}

@override@JsonKey() final  bool fitsAllVehicles;
@override@JsonKey() final  bool isFeatured;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  bool isInStock;
/// Kept by the server.
@override@JsonKey(includeToJson: false) final  int likesCount;
@override@JsonKey(includeToJson: false) final  int commentsCount;
/// Whether customers may comment, unless comments are closed everywhere.
@override@JsonKey(includeToJson: false) final  bool commentsOpen;
 final  List<CatalogImage> _images;
@override@JsonKey(name: 'product_images') List<CatalogImage> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<VehicleFit> _fits;
@override@JsonKey(name: 'product_vehicle_compatibility') List<VehicleFit> get fits {
  if (_fits is EqualUnmodifiableListView) return _fits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fits);
}


/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCopyWith<_Product> get copyWith => __$ProductCopyWithImpl<_Product>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Product&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.descriptionAr, descriptionAr) || other.descriptionAr == descriptionAr)&&(identical(other.descriptionEn, descriptionEn) || other.descriptionEn == descriptionEn)&&(identical(other.price, price) || other.price == price)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.discountEndsAt, discountEndsAt) || other.discountEndsAt == discountEndsAt)&&const DeepCollectionEquality().equals(other.specs, _specs)&&(identical(other.fitsAllVehicles, fitsAllVehicles) || other.fitsAllVehicles == fitsAllVehicles)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isInStock, isInStock) || other.isInStock == isInStock)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.commentsCount, commentsCount) || other.commentsCount == commentsCount)&&(identical(other.commentsOpen, commentsOpen) || other.commentsOpen == commentsOpen)&&const DeepCollectionEquality().equals(other.images, _images)&&const DeepCollectionEquality().equals(other.fits, _fits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,categoryId,nameAr,nameEn,descriptionAr,descriptionEn,price,oldPrice,discountEndsAt,const DeepCollectionEquality().hash(_specs),fitsAllVehicles,isFeatured,isActive,isInStock,likesCount,commentsCount,commentsOpen,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_fits)]);
}

@override
String toString() {
    return 'Product(id: $id, categoryId: $categoryId, nameAr: $nameAr, nameEn: $nameEn, descriptionAr: $descriptionAr, descriptionEn: $descriptionEn, price: $price, oldPrice: $oldPrice, discountEndsAt: $discountEndsAt, specs: $specs, fitsAllVehicles: $fitsAllVehicles, isFeatured: $isFeatured, isActive: $isActive, isInStock: $isInStock, likesCount: $likesCount, commentsCount: $commentsCount, commentsOpen: $commentsOpen, images: $images, fits: $fits)';
}


}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) = __$ProductCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String nameAr, String? nameEn, String descriptionAr, String? descriptionEn, int price, int? oldPrice, DateTime? discountEndsAt, List<ProductSpec> specs, bool fitsAllVehicles, bool isFeatured, bool isActive, bool isInStock,@JsonKey(includeToJson: false) int likesCount,@JsonKey(includeToJson: false) int commentsCount,@JsonKey(includeToJson: false) bool commentsOpen,@JsonKey(name: 'product_images') List<CatalogImage> images,@JsonKey(name: 'product_vehicle_compatibility') List<VehicleFit> fits
});




}
/// @nodoc
class __$ProductCopyWithImpl<$Res>
    implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? nameAr = null,Object? nameEn = freezed,Object? descriptionAr = null,Object? descriptionEn = freezed,Object? price = null,Object? oldPrice = freezed,Object? discountEndsAt = freezed,Object? specs = null,Object? fitsAllVehicles = null,Object? isFeatured = null,Object? isActive = null,Object? isInStock = null,Object? likesCount = null,Object? commentsCount = null,Object? commentsOpen = null,Object? images = null,Object? fits = null,}) {
  return _then(_Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,descriptionAr: null == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String,descriptionEn: freezed == descriptionEn ? _self.descriptionEn : descriptionEn // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as int?,discountEndsAt: freezed == discountEndsAt ? _self.discountEndsAt : discountEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,specs: null == specs ? _self._specs : specs // ignore: cast_nullable_to_non_nullable
as List<ProductSpec>,fitsAllVehicles: null == fitsAllVehicles ? _self.fitsAllVehicles : fitsAllVehicles // ignore: cast_nullable_to_non_nullable
as bool,isFeatured: null == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isInStock: null == isInStock ? _self.isInStock : isInStock // ignore: cast_nullable_to_non_nullable
as bool,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,commentsOpen: null == commentsOpen ? _self.commentsOpen : commentsOpen // ignore: cast_nullable_to_non_nullable
as bool,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<CatalogImage>,fits: null == fits ? _self._fits : fits // ignore: cast_nullable_to_non_nullable
as List<VehicleFit>,
  ));
}


}


/// @nodoc
mixin _$Offer {

 String get id; String get titleAr; String? get titleEn; String get imagePath; DateTime get startsAt; DateTime? get endsAt; String? get productId; String? get serviceId; bool get isActive; int get sortOrder;
/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferCopyWith<Offer> get copyWith => _$OfferCopyWithImpl<Offer>(this as Offer, _$identity);

  /// Serializes this Offer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Offer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Offer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.titleAr, _this.titleAr) || other.titleAr == _this.titleAr)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Offer;
  return Object.hash(runtimeType,_this.id,_this.titleAr,_this.titleEn,_this.imagePath,_this.startsAt,_this.endsAt,_this.productId,_this.serviceId,_this.isActive,_this.sortOrder);
}

@override
String toString() {
  final _this = this as Offer;
  return 'Offer(id: ${_this.id}, titleAr: ${_this.titleAr}, titleEn: ${_this.titleEn}, imagePath: ${_this.imagePath}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, productId: ${_this.productId}, serviceId: ${_this.serviceId}, isActive: ${_this.isActive}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $OfferCopyWith<$Res>  {
  factory $OfferCopyWith(Offer value, $Res Function(Offer) _then) = _$OfferCopyWithImpl;
@useResult
$Res call({
 String id, String titleAr, String? titleEn, String imagePath, DateTime startsAt, DateTime? endsAt, String? productId, String? serviceId, bool isActive, int sortOrder
});




}
/// @nodoc
class _$OfferCopyWithImpl<$Res>
    implements $OfferCopyWith<$Res> {
  _$OfferCopyWithImpl(this._self, this._then);

  final Offer _self;
  final $Res Function(Offer) _then;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titleAr = null,Object? titleEn = freezed,Object? imagePath = null,Object? startsAt = null,Object? endsAt = freezed,Object? productId = freezed,Object? serviceId = freezed,Object? isActive = null,Object? sortOrder = null,}) {
  return _then(Offer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: freezed == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String?,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Offer].
extension OfferPatterns on Offer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Offer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Offer value)  $default,){
final _that = this;
switch (_that) {
case _Offer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Offer value)?  $default,){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String titleAr,  String? titleEn,  String imagePath,  DateTime startsAt,  DateTime? endsAt,  String? productId,  String? serviceId,  bool isActive,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.id,_that.titleAr,_that.titleEn,_that.imagePath,_that.startsAt,_that.endsAt,_that.productId,_that.serviceId,_that.isActive,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String titleAr,  String? titleEn,  String imagePath,  DateTime startsAt,  DateTime? endsAt,  String? productId,  String? serviceId,  bool isActive,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _Offer():
return $default(_that.id,_that.titleAr,_that.titleEn,_that.imagePath,_that.startsAt,_that.endsAt,_that.productId,_that.serviceId,_that.isActive,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String titleAr,  String? titleEn,  String imagePath,  DateTime startsAt,  DateTime? endsAt,  String? productId,  String? serviceId,  bool isActive,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.id,_that.titleAr,_that.titleEn,_that.imagePath,_that.startsAt,_that.endsAt,_that.productId,_that.serviceId,_that.isActive,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Offer implements Offer {
  const _Offer({required this.id, required this.titleAr, this.titleEn, required this.imagePath, required this.startsAt, this.endsAt, this.productId, this.serviceId, this.isActive = true, this.sortOrder = 0});
  factory _Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);

@override final  String id;
@override final  String titleAr;
@override final  String? titleEn;
@override final  String imagePath;
@override final  DateTime startsAt;
@override final  DateTime? endsAt;
@override final  String? productId;
@override final  String? serviceId;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int sortOrder;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferCopyWith<_Offer> get copyWith => __$OfferCopyWithImpl<_Offer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Offer&&(identical(other.id, id) || other.id == id)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,titleAr,titleEn,imagePath,startsAt,endsAt,productId,serviceId,isActive,sortOrder);
}

@override
String toString() {
    return 'Offer(id: $id, titleAr: $titleAr, titleEn: $titleEn, imagePath: $imagePath, startsAt: $startsAt, endsAt: $endsAt, productId: $productId, serviceId: $serviceId, isActive: $isActive, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$OfferCopyWith<$Res> implements $OfferCopyWith<$Res> {
  factory _$OfferCopyWith(_Offer value, $Res Function(_Offer) _then) = __$OfferCopyWithImpl;
@override @useResult
$Res call({
 String id, String titleAr, String? titleEn, String imagePath, DateTime startsAt, DateTime? endsAt, String? productId, String? serviceId, bool isActive, int sortOrder
});




}
/// @nodoc
class __$OfferCopyWithImpl<$Res>
    implements _$OfferCopyWith<$Res> {
  __$OfferCopyWithImpl(this._self, this._then);

  final _Offer _self;
  final $Res Function(_Offer) _then;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleAr = null,Object? titleEn = freezed,Object? imagePath = null,Object? startsAt = null,Object? endsAt = freezed,Object? productId = freezed,Object? serviceId = freezed,Object? isActive = null,Object? sortOrder = null,}) {
  return _then(_Offer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: freezed == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String?,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
