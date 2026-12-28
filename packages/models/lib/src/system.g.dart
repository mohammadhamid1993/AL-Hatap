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
  NotificationType.test: 'test',
  NotificationType.other: 'other',
};
