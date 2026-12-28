import 'package:freezed_annotation/freezed_annotation.dart';

import 'catalog.dart';
import 'fulfillment_method.dart';
import 'order_status.dart';

part 'orders.freezed.dart';
part 'orders.g.dart';

/// Kept on the device until the order is sent. Prices are not trusted: the
/// server quotes them again.
@freezed
abstract class CartLine with _$CartLine {
  const factory CartLine({required String productId, required int quantity}) =
      _CartLine;

  factory CartLine.fromJson(Map<String, dynamic> json) =>
      _$CartLineFromJson(json);
}

@freezed
abstract class Quote with _$Quote {
  const factory Quote({
    required int subtotal,
    @Default(0) int discount,
    required int deliveryFee,
    required int total,
  }) = _Quote;

  factory Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);
}

@freezed
abstract class Governorate with _$Governorate {
  const factory Governorate({
    required String id,
    required String nameAr,
    required String nameEn,
    int? feeOverride,
    @Default(true) bool isEnabled,
  }) = _Governorate;

  factory Governorate.fromJson(Map<String, dynamic> json) =>
      _$GovernorateFromJson(json);
}

@freezed
abstract class DeliverySettings with _$DeliverySettings {
  const factory DeliverySettings({
    required bool isEnabled,
    required int defaultFee,
  }) = _DeliverySettings;

  factory DeliverySettings.fromJson(Map<String, dynamic> json) =>
      _$DeliverySettingsFromJson(json);
}

/// Where to deliver. Sent with the order and never kept on the device.
@freezed
abstract class DeliveryAddress with _$DeliveryAddress {
  const factory DeliveryAddress({
    required String name,
    required String phone,
    required String governorateId,
    required double latitude,
    required double longitude,
    String? notes,
  }) = _DeliveryAddress;

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) =>
      _$DeliveryAddressFromJson(json);
}

Object? _picture(Map<dynamic, dynamic> row, String _) =>
    firstPicture(row['products'], 'product_images');

@freezed
abstract class OrderItem with _$OrderItem {
  const factory OrderItem({
    required String id,
    required String productId,
    required String nameAr,
    String? nameEn,
    required int unitPrice,
    required int quantity,
    required int lineTotal,

    /// Null once the product is gone.
    @JsonKey(readValue: _picture, includeToJson: false) String? imagePath,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);
}

/// Removed by the server some days after the order ends.
@freezed
abstract class OrderDelivery with _$OrderDelivery {
  const factory OrderDelivery({
    required double latitude,
    required double longitude,
    String? notes,
    @JsonKey(name: 'governorates') Governorate? governorate,
  }) = _OrderDelivery;

  factory OrderDelivery.fromJson(Map<String, dynamic> json) =>
      _$OrderDeliveryFromJson(json);
}

@freezed
abstract class OrderEvent with _$OrderEvent {
  const factory OrderEvent({
    required OrderStatus status,
    String? note,
    required DateTime createdAt,
  }) = _OrderEvent;

  factory OrderEvent.fromJson(Map<String, dynamic> json) =>
      _$OrderEventFromJson(json);
}

@freezed
abstract class Order with _$Order {
  const factory Order({
    required String id,
    required int orderNumber,
    required String profileId,

    /// Null once the customer deletes the account.
    String? customerName,
    String? customerPhone,
    required FulfillmentMethod fulfillment,
    required OrderStatus status,
    required int subtotal,
    @Default(0) int discount,
    required int deliveryFee,
    required int total,
    String? couponCode,
    String? customerNote,
    String? statusReason,
    required DateTime createdAt,
    @JsonKey(name: 'order_items') @Default(<OrderItem>[]) List<OrderItem> items,
    @JsonKey(name: 'order_delivery_details') OrderDelivery? delivery,
    @JsonKey(name: 'order_status_history')
    @Default(<OrderEvent>[])
    List<OrderEvent> history,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}
