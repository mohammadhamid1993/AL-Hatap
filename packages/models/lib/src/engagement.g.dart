// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engagement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OilReminder _$OilReminderFromJson(Map<String, dynamic> json) => _OilReminder(
  id: json['id'] as String,
  vehicleId: json['vehicle_id'] as String?,
  changedOn: DateTime.parse(json['changed_on'] as String),
  dueOn: DateTime.parse(json['due_on'] as String),
  isEnabled: json['is_enabled'] as bool,
  vehicle: json['vehicles'] == null
      ? null
      : Vehicle.fromJson(json['vehicles'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OilReminderToJson(_OilReminder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicle_id': instance.vehicleId,
      'changed_on': instance.changedOn.toIso8601String(),
      'due_on': instance.dueOn.toIso8601String(),
      'is_enabled': instance.isEnabled,
      'vehicles': instance.vehicle?.toJson(),
    };

_Review _$ReviewFromJson(Map<String, dynamic> json) => _Review(
  id: json['id'] as String,
  bookingId: json['booking_id'] as String?,
  orderId: json['order_id'] as String?,
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  customer: json['profiles'] == null
      ? null
      : Profile.fromJson(json['profiles'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ReviewToJson(_Review instance) => <String, dynamic>{
  'id': instance.id,
  'booking_id': instance.bookingId,
  'order_id': instance.orderId,
  'rating': instance.rating,
  'comment': instance.comment,
  'created_at': instance.createdAt.toIso8601String(),
  'profiles': instance.customer?.toJson(),
};

_Coupon _$CouponFromJson(Map<String, dynamic> json) => _Coupon(
  id: json['id'] as String,
  code: json['code'] as String,
  percent: (json['percent'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toInt(),
  maxDiscount: (json['max_discount'] as num?)?.toInt(),
  minSubtotal: (json['min_subtotal'] as num?)?.toInt() ?? 0,
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: json['ends_at'] == null
      ? null
      : DateTime.parse(json['ends_at'] as String),
  maxUses: (json['max_uses'] as num?)?.toInt(),
  maxUsesPerCustomer: (json['max_uses_per_customer'] as num?)?.toInt() ?? 1,
  isActive: json['is_active'] as bool? ?? true,
  uses: (json['uses'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CouponToJson(_Coupon instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'percent': instance.percent,
  'amount': instance.amount,
  'max_discount': instance.maxDiscount,
  'min_subtotal': instance.minSubtotal,
  'starts_at': instance.startsAt.toIso8601String(),
  'ends_at': instance.endsAt?.toIso8601String(),
  'max_uses': instance.maxUses,
  'max_uses_per_customer': instance.maxUsesPerCustomer,
  'is_active': instance.isActive,
};
