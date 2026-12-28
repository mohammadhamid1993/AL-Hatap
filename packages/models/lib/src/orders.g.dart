// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartLine _$CartLineFromJson(Map<String, dynamic> json) => _CartLine(
  productId: json['product_id'] as String,
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$CartLineToJson(_CartLine instance) => <String, dynamic>{
  'product_id': instance.productId,
  'quantity': instance.quantity,
};

_Quote _$QuoteFromJson(Map<String, dynamic> json) => _Quote(
  subtotal: (json['subtotal'] as num).toInt(),
  discount: (json['discount'] as num?)?.toInt() ?? 0,
  deliveryFee: (json['delivery_fee'] as num).toInt(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$QuoteToJson(_Quote instance) => <String, dynamic>{
  'subtotal': instance.subtotal,
  'discount': instance.discount,
  'delivery_fee': instance.deliveryFee,
  'total': instance.total,
};

_Governorate _$GovernorateFromJson(Map<String, dynamic> json) => _Governorate(
  id: json['id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String,
  feeOverride: (json['fee_override'] as num?)?.toInt(),
  isEnabled: json['is_enabled'] as bool? ?? true,
);

Map<String, dynamic> _$GovernorateToJson(_Governorate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'fee_override': instance.feeOverride,
      'is_enabled': instance.isEnabled,
    };

_DeliverySettings _$DeliverySettingsFromJson(Map<String, dynamic> json) =>
    _DeliverySettings(
      isEnabled: json['is_enabled'] as bool,
      defaultFee: (json['default_fee'] as num).toInt(),
    );

Map<String, dynamic> _$DeliverySettingsToJson(_DeliverySettings instance) =>
    <String, dynamic>{
      'is_enabled': instance.isEnabled,
      'default_fee': instance.defaultFee,
    };

_DeliveryAddress _$DeliveryAddressFromJson(Map<String, dynamic> json) =>
    _DeliveryAddress(
      name: json['name'] as String,
      phone: json['phone'] as String,
      governorateId: json['governorate_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$DeliveryAddressToJson(_DeliveryAddress instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'governorate_id': instance.governorateId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'notes': instance.notes,
    };

_OrderItem _$OrderItemFromJson(Map<String, dynamic> json) => _OrderItem(
  id: json['id'] as String,
  productId: json['product_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  unitPrice: (json['unit_price'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  lineTotal: (json['line_total'] as num).toInt(),
  imagePath: _picture(json, 'image_path') as String?,
);

Map<String, dynamic> _$OrderItemToJson(_OrderItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'unit_price': instance.unitPrice,
      'quantity': instance.quantity,
      'line_total': instance.lineTotal,
    };

_OrderDelivery _$OrderDeliveryFromJson(Map<String, dynamic> json) =>
    _OrderDelivery(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      notes: json['notes'] as String?,
      governorate: json['governorates'] == null
          ? null
          : Governorate.fromJson(json['governorates'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderDeliveryToJson(_OrderDelivery instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'notes': instance.notes,
      'governorates': instance.governorate?.toJson(),
    };

_OrderEvent _$OrderEventFromJson(Map<String, dynamic> json) => _OrderEvent(
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  note: json['note'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$OrderEventToJson(_OrderEvent instance) =>
    <String, dynamic>{
      'status': _$OrderStatusEnumMap[instance.status]!,
      'note': instance.note,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$OrderStatusEnumMap = {
  OrderStatus.pendingConfirmation: 'pending_confirmation',
  OrderStatus.preparing: 'preparing',
  OrderStatus.readyForPickup: 'ready_for_pickup',
  OrderStatus.outForDelivery: 'out_for_delivery',
  OrderStatus.completed: 'completed',
  OrderStatus.rejected: 'rejected',
  OrderStatus.cancelled: 'cancelled',
};

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  id: json['id'] as String,
  orderNumber: (json['order_number'] as num).toInt(),
  profileId: json['profile_id'] as String,
  customerName: json['customer_name'] as String?,
  customerPhone: json['customer_phone'] as String?,
  fulfillment: $enumDecode(_$FulfillmentMethodEnumMap, json['fulfillment']),
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  subtotal: (json['subtotal'] as num).toInt(),
  discount: (json['discount'] as num?)?.toInt() ?? 0,
  deliveryFee: (json['delivery_fee'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  couponCode: json['coupon_code'] as String?,
  customerNote: json['customer_note'] as String?,
  statusReason: json['status_reason'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  items:
      (json['order_items'] as List<dynamic>?)
          ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderItem>[],
  delivery: json['order_delivery_details'] == null
      ? null
      : OrderDelivery.fromJson(
          json['order_delivery_details'] as Map<String, dynamic>,
        ),
  history:
      (json['order_status_history'] as List<dynamic>?)
          ?.map((e) => OrderEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderEvent>[],
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'id': instance.id,
  'order_number': instance.orderNumber,
  'profile_id': instance.profileId,
  'customer_name': instance.customerName,
  'customer_phone': instance.customerPhone,
  'fulfillment': _$FulfillmentMethodEnumMap[instance.fulfillment]!,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'subtotal': instance.subtotal,
  'discount': instance.discount,
  'delivery_fee': instance.deliveryFee,
  'total': instance.total,
  'coupon_code': instance.couponCode,
  'customer_note': instance.customerNote,
  'status_reason': instance.statusReason,
  'created_at': instance.createdAt.toIso8601String(),
  'order_items': instance.items.map((e) => e.toJson()).toList(),
  'order_delivery_details': instance.delivery?.toJson(),
  'order_status_history': instance.history.map((e) => e.toJson()).toList(),
};

const _$FulfillmentMethodEnumMap = {
  FulfillmentMethod.delivery: 'delivery',
  FulfillmentMethod.pickup: 'pickup',
};
