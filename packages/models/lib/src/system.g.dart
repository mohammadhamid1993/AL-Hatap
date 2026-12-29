// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CentreInfo _$CentreInfoFromJson(Map<String, dynamic> json) => _CentreInfo(
  whatsappPhone: json['whatsapp_phone'] as String?,
  addressAr: json['address_ar'] as String?,
  addressEn: json['address_en'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  loyaltyRequiredCount: (json['loyalty_required_count'] as num).toInt(),
  deliveryRetentionDays: (json['delivery_retention_days'] as num).toInt(),
  oilChangeIntervalDays:
      (json['oil_change_interval_days'] as num?)?.toInt() ?? 90,
  aboutAr: json['about_ar'] as String?,
  aboutEn: json['about_en'] as String?,
  referralAmount: (json['referral_amount'] as num?)?.toInt(),
  referralValidDays: (json['referral_valid_days'] as num?)?.toInt() ?? 60,
  commentsEnabled: json['comments_enabled'] as bool? ?? true,
);

Map<String, dynamic> _$CentreInfoToJson(_CentreInfo instance) =>
    <String, dynamic>{
      'whatsapp_phone': instance.whatsappPhone,
      'address_ar': instance.addressAr,
      'address_en': instance.addressEn,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'loyalty_required_count': instance.loyaltyRequiredCount,
      'delivery_retention_days': instance.deliveryRetentionDays,
      'oil_change_interval_days': instance.oilChangeIntervalDays,
      'about_ar': instance.aboutAr,
      'about_en': instance.aboutEn,
      'referral_amount': instance.referralAmount,
      'referral_valid_days': instance.referralValidDays,
    };

_CustomerLevel _$CustomerLevelFromJson(Map<String, dynamic> json) =>
    _CustomerLevel(
      id: $enumDecode(_$LevelIdEnumMap, json['id']),
      minVisits: (json['min_visits'] as num).toInt(),
      perksAr: json['perks_ar'] as String?,
      perksEn: json['perks_en'] as String?,
    );

Map<String, dynamic> _$CustomerLevelToJson(_CustomerLevel instance) =>
    <String, dynamic>{
      'id': _$LevelIdEnumMap[instance.id]!,
      'min_visits': instance.minVisits,
      'perks_ar': instance.perksAr,
      'perks_en': instance.perksEn,
    };

const _$LevelIdEnumMap = {
  LevelId.silver: 'silver',
  LevelId.gold: 'gold',
  LevelId.diamond: 'diamond',
};

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      type: $enumDecode(
        _$NotificationTypeEnumMap,
        json['type'],
        unknownValue: NotificationType.other,
      ),
      titleAr: json['title_ar'] as String,
      titleEn: json['title_en'] as String,
      bodyAr: json['body_ar'] as String,
      bodyEn: json['body_en'] as String,
      entityId: json['entity_id'] as String?,
      readAt: json['read_at'] == null
          ? null
          : DateTime.parse(json['read_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'body_ar': instance.bodyAr,
      'body_en': instance.bodyEn,
      'entity_id': instance.entityId,
      'read_at': instance.readAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.booking: 'booking',
  NotificationType.order: 'order',
  NotificationType.loyalty: 'loyalty',
  NotificationType.offer: 'offer',
  NotificationType.reminder: 'reminder',
  NotificationType.product: 'product',
  NotificationType.service: 'service',
  NotificationType.test: 'test',
  NotificationType.message: 'message',
  NotificationType.extra: 'extra',
  NotificationType.productComment: 'product_comment',
  NotificationType.serviceComment: 'service_comment',
  NotificationType.referral: 'referral',
  NotificationType.staffBooking: 'staff_booking',
  NotificationType.staffOrder: 'staff_order',
  NotificationType.staffComment: 'staff_comment',
  NotificationType.staffReview: 'staff_review',
  NotificationType.staffRequest: 'staff_request',
  NotificationType.staffSecurity: 'staff_security',
  NotificationType.other: 'other',
};
