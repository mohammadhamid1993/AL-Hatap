import 'package:freezed_annotation/freezed_annotation.dart';

part 'system.freezed.dart';
part 'system.g.dart';

@freezed
abstract class CentreInfo with _$CentreInfo {
  const factory CentreInfo({
    String? whatsappPhone,
    String? addressAr,
    String? addressEn,
    double? latitude,
    double? longitude,
    required int loyaltyRequiredCount,
    required int deliveryRetentionDays,
    @Default(90) int oilChangeIntervalDays,
  }) = _CentreInfo;

  factory CentreInfo.fromJson(Map<String, dynamic> json) =>
      _$CentreInfoFromJson(json);
}

@JsonEnum()
enum NotificationType {
  booking,
  order,
  loyalty,
  offer,
  reminder,
  product,
  test,

  /// A kind added after this version of the app.
  other,
}

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    @JsonKey(unknownEnumValue: NotificationType.other)
    required NotificationType type,
    required String titleAr,
    required String titleEn,
    required String bodyAr,
    required String bodyEn,
    String? entityId,
    DateTime? readAt,
    required DateTime createdAt,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}
