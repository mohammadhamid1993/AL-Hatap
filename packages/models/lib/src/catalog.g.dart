// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogImage _$CatalogImageFromJson(Map<String, dynamic> json) =>
    _CatalogImage(
      id: json['id'] as String,
      storagePath: json['storage_path'] as String,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CatalogImageToJson(_CatalogImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storage_path': instance.storagePath,
      'sort_order': instance.sortOrder,
    };

_ServiceCategory _$ServiceCategoryFromJson(Map<String, dynamic> json) =>
    _ServiceCategory(
      id: json['id'] as String,
      code: json['code'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String?,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$ServiceCategoryToJson(_ServiceCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'sort_order': instance.sortOrder,
      'is_active': instance.isActive,
    };

_CarService _$CarServiceFromJson(Map<String, dynamic> json) => _CarService(
  id: json['id'] as String,
  categoryId: json['category_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  descriptionAr: json['description_ar'] as String? ?? '',
  descriptionEn: json['description_en'] as String?,
  price: (json['price'] as num).toInt(),
  oldPrice: (json['old_price'] as num?)?.toInt(),
  discountEndsAt: json['discount_ends_at'] == null
      ? null
      : DateTime.parse(json['discount_ends_at'] as String),
  priceIsStarting: json['price_is_starting'] as bool? ?? false,
  durationMinutes: (json['duration_minutes'] as num).toInt(),
  countsForLoyalty: json['counts_for_loyalty'] as bool? ?? false,
  isBookable: json['is_bookable'] as bool? ?? true,
  isActive: json['is_active'] as bool? ?? true,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  likesCount: (json['likes_count'] as num?)?.toInt() ?? 0,
  commentsCount: (json['comments_count'] as num?)?.toInt() ?? 0,
  commentsOpen: json['comments_open'] as bool? ?? true,
  images:
      (json['service_images'] as List<dynamic>?)
          ?.map((e) => CatalogImage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogImage>[],
);

Map<String, dynamic> _$CarServiceToJson(_CarService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'price': instance.price,
      'old_price': instance.oldPrice,
      'discount_ends_at': instance.discountEndsAt?.toIso8601String(),
      'price_is_starting': instance.priceIsStarting,
      'duration_minutes': instance.durationMinutes,
      'counts_for_loyalty': instance.countsForLoyalty,
      'is_bookable': instance.isBookable,
      'is_active': instance.isActive,
      'sort_order': instance.sortOrder,
      'service_images': instance.images.map((e) => e.toJson()).toList(),
    };

_ProductCategory _$ProductCategoryFromJson(Map<String, dynamic> json) =>
    _ProductCategory(
      id: json['id'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String?,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$ProductCategoryToJson(_ProductCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'sort_order': instance.sortOrder,
      'is_active': instance.isActive,
    };

_ProductSpec _$ProductSpecFromJson(Map<String, dynamic> json) => _ProductSpec(
  labelAr: json['label_ar'] as String,
  valueAr: json['value_ar'] as String,
  labelEn: json['label_en'] as String?,
  valueEn: json['value_en'] as String?,
);

Map<String, dynamic> _$ProductSpecToJson(_ProductSpec instance) =>
    <String, dynamic>{
      'label_ar': instance.labelAr,
      'value_ar': instance.valueAr,
      'label_en': instance.labelEn,
      'value_en': instance.valueEn,
    };

_VehicleFit _$VehicleFitFromJson(Map<String, dynamic> json) => _VehicleFit(
  makeId: json['make_id'] as String,
  modelId: json['model_id'] as String?,
  yearFrom: (json['year_from'] as num?)?.toInt(),
  yearTo: (json['year_to'] as num?)?.toInt(),
);

Map<String, dynamic> _$VehicleFitToJson(_VehicleFit instance) =>
    <String, dynamic>{
      'make_id': instance.makeId,
      'model_id': instance.modelId,
      'year_from': instance.yearFrom,
      'year_to': instance.yearTo,
    };

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: json['id'] as String,
  categoryId: json['category_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  descriptionAr: json['description_ar'] as String? ?? '',
  descriptionEn: json['description_en'] as String?,
  price: (json['price'] as num).toInt(),
  oldPrice: (json['old_price'] as num?)?.toInt(),
  discountEndsAt: json['discount_ends_at'] == null
      ? null
      : DateTime.parse(json['discount_ends_at'] as String),
  specs:
      (json['specs'] as List<dynamic>?)
          ?.map((e) => ProductSpec.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProductSpec>[],
  fitsAllVehicles: json['fits_all_vehicles'] as bool? ?? false,
  isFeatured: json['is_featured'] as bool? ?? false,
  isActive: json['is_active'] as bool? ?? true,
  isInStock: json['is_in_stock'] as bool? ?? false,
  likesCount: (json['likes_count'] as num?)?.toInt() ?? 0,
  commentsCount: (json['comments_count'] as num?)?.toInt() ?? 0,
  commentsOpen: json['comments_open'] as bool? ?? true,
  images:
      (json['product_images'] as List<dynamic>?)
          ?.map((e) => CatalogImage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogImage>[],
  fits:
      (json['product_vehicle_compatibility'] as List<dynamic>?)
          ?.map((e) => VehicleFit.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VehicleFit>[],
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'category_id': instance.categoryId,
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
  'description_ar': instance.descriptionAr,
  'description_en': instance.descriptionEn,
  'price': instance.price,
  'old_price': instance.oldPrice,
  'discount_ends_at': instance.discountEndsAt?.toIso8601String(),
  'specs': instance.specs.map((e) => e.toJson()).toList(),
  'fits_all_vehicles': instance.fitsAllVehicles,
  'is_featured': instance.isFeatured,
  'is_active': instance.isActive,
  'is_in_stock': instance.isInStock,
  'product_images': instance.images.map((e) => e.toJson()).toList(),
  'product_vehicle_compatibility': instance.fits
      .map((e) => e.toJson())
      .toList(),
};

_Offer _$OfferFromJson(Map<String, dynamic> json) => _Offer(
  id: json['id'] as String,
  titleAr: json['title_ar'] as String,
  titleEn: json['title_en'] as String?,
  imagePath: json['image_path'] as String,
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: json['ends_at'] == null
      ? null
      : DateTime.parse(json['ends_at'] as String),
  productId: json['product_id'] as String?,
  serviceId: json['service_id'] as String?,
  isActive: json['is_active'] as bool? ?? true,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$OfferToJson(_Offer instance) => <String, dynamic>{
  'id': instance.id,
  'title_ar': instance.titleAr,
  'title_en': instance.titleEn,
  'image_path': instance.imagePath,
  'starts_at': instance.startsAt.toIso8601String(),
  'ends_at': instance.endsAt?.toIso8601String(),
  'product_id': instance.productId,
  'service_id': instance.serviceId,
  'is_active': instance.isActive,
  'sort_order': instance.sortOrder,
};
