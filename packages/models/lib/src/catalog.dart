import 'package:freezed_annotation/freezed_annotation.dart';

import 'people.dart';

part 'catalog.freezed.dart';
part 'catalog.g.dart';

@freezed
abstract class CatalogImage with _$CatalogImage {
  const factory CatalogImage({
    required String id,
    required String storagePath,
    @Default(0) int sortOrder,
  }) = _CatalogImage;

  factory CatalogImage.fromJson(Map<String, dynamic> json) =>
      _$CatalogImageFromJson(json);
}

@freezed
abstract class ServiceCategory with _$ServiceCategory {
  const factory ServiceCategory({
    required String id,
    required String code,
    required String nameAr,
    String? nameEn,
    @Default(0) int sortOrder,
    @Default(true) bool isActive,
  }) = _ServiceCategory;

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);
}

/// The first picture of a product or service that came along with a row that
/// points at it.
String? firstPicture(Object? owner, String images) {
  final pictures = owner is Map && owner[images] is List
      ? [...(owner[images] as List).cast<Map<String, dynamic>>()]
      : const <Map<String, dynamic>>[];
  if (pictures.isEmpty) return null;
  pictures.sort(
    (a, b) => (a['sort_order'] as int).compareTo(b['sort_order'] as int),
  );
  return pictures.first['storage_path'] as String;
}

/// Something the centre does to a car.
@freezed
abstract class CarService with _$CarService {
  const factory CarService({
    required String id,
    required String categoryId,
    required String nameAr,
    String? nameEn,
    @Default('') String descriptionAr,
    String? descriptionEn,
    required int price,

    /// What it cost before the discount, if there is one.
    int? oldPrice,

    /// When the old price returns by itself.
    DateTime? discountEndsAt,
    @Default(false) bool priceIsStarting,
    required int durationMinutes,
    @Default(false) bool countsForLoyalty,
    @Default(true) bool isBookable,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,

    /// Kept by the server.
    @JsonKey(includeToJson: false) @Default(0) int likesCount,
    @JsonKey(includeToJson: false) @Default(0) int commentsCount,

    /// Whether customers may comment, unless comments are closed everywhere.
    @JsonKey(includeToJson: false) @Default(true) bool commentsOpen,
    @JsonKey(name: 'service_images')
    @Default(<CatalogImage>[])
    List<CatalogImage> images,
  }) = _CarService;

  factory CarService.fromJson(Map<String, dynamic> json) =>
      _$CarServiceFromJson(json);
}

@freezed
abstract class ProductCategory with _$ProductCategory {
  const factory ProductCategory({
    required String id,
    required String nameAr,
    String? nameEn,
    @Default(0) int sortOrder,
    @Default(true) bool isActive,
  }) = _ProductCategory;

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryFromJson(json);
}

@freezed
abstract class ProductSpec with _$ProductSpec {
  const factory ProductSpec({
    required String labelAr,
    required String valueAr,
    String? labelEn,
    String? valueEn,
  }) = _ProductSpec;

  factory ProductSpec.fromJson(Map<String, dynamic> json) =>
      _$ProductSpecFromJson(json);
}

/// Cars a product fits. A missing model or year bound means any.
@freezed
abstract class VehicleFit with _$VehicleFit {
  const factory VehicleFit({
    required String makeId,
    String? modelId,
    int? yearFrom,
    int? yearTo,
  }) = _VehicleFit;

  factory VehicleFit.fromJson(Map<String, dynamic> json) =>
      _$VehicleFitFromJson(json);
}

@freezed
abstract class Product with _$Product {
  const factory Product({
    required String id,
    required String categoryId,
    required String nameAr,
    String? nameEn,
    @Default('') String descriptionAr,
    String? descriptionEn,
    required int price,

    /// What it cost before the discount, if there is one.
    int? oldPrice,

    /// When the old price returns by itself.
    DateTime? discountEndsAt,
    @Default(<ProductSpec>[]) List<ProductSpec> specs,
    @Default(false) bool fitsAllVehicles,
    @Default(false) bool isFeatured,
    @Default(true) bool isActive,
    @Default(false) bool isInStock,

    /// Kept by the server.
    @JsonKey(includeToJson: false) @Default(0) int likesCount,
    @JsonKey(includeToJson: false) @Default(0) int commentsCount,

    /// Whether customers may comment, unless comments are closed everywhere.
    @JsonKey(includeToJson: false) @Default(true) bool commentsOpen,
    @JsonKey(name: 'product_images')
    @Default(<CatalogImage>[])
    List<CatalogImage> images,
    @JsonKey(name: 'product_vehicle_compatibility')
    @Default(<VehicleFit>[])
    List<VehicleFit> fits,
  }) = _Product;

  const Product._();

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  /// Whether it is said to fit [car]. One typed by hand fits only what fits
  /// every car.
  bool fitsCar(Vehicle car) =>
      fitsAllVehicles ||
      fits.any(
        (fit) =>
            fit.makeId == car.makeId &&
            (fit.modelId == null || fit.modelId == car.modelId) &&
            (fit.yearFrom ?? 0) <= car.year &&
            (fit.yearTo ?? 9999) >= car.year,
      );
}

/// A banner, optionally leading to a product or a service.
@freezed
abstract class Offer with _$Offer {
  const factory Offer({
    required String id,
    required String titleAr,
    String? titleEn,
    required String imagePath,
    required DateTime startsAt,
    DateTime? endsAt,
    String? productId,
    String? serviceId,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
  }) = _Offer;

  factory Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);
}
