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
    String? aboutAr,
    String? aboutEn,

    /// What each of two friends gets. Null means inviting friends is off.
    int? referralAmount,
    @Default(60) int referralValidDays,

    /// Changed on its own, not with the rest.
    @JsonKey(includeToJson: false) @Default(true) bool commentsEnabled,
  }) = _CentreInfo;

  factory CentreInfo.fromJson(Map<String, dynamic> json) =>
      _$CentreInfoFromJson(json);
}

/// Customers' levels, lowest first.
@JsonEnum()
enum LevelId { silver, gold, diamond }

@freezed
abstract class CustomerLevel with _$CustomerLevel {
  const factory CustomerLevel({
    required LevelId id,
    required int minVisits,
    String? perksAr,
    String? perksEn,
  }) = _CustomerLevel;

  factory CustomerLevel.fromJson(Map<String, dynamic> json) =>
      _$CustomerLevelFromJson(json);
}

/// The highest of [levels] reached with [visits], and the one after it.
({CustomerLevel? now, CustomerLevel? next}) levelAt(
  List<CustomerLevel> levels,
  int visits,
) {
  final ordered = [...levels]
    ..sort((a, b) => a.minVisits.compareTo(b.minVisits));
  return (
    now: ordered.where((level) => level.minVisits <= visits).lastOrNull,
    next: ordered.where((level) => level.minVisits > visits).firstOrNull,
  );
}

@JsonEnum(valueField: 'wireValue')
enum NotificationType {
  booking('booking'),
  order('order'),
  loyalty('loyalty'),
  offer('offer'),
  reminder('reminder'),
  product('product'),
  service('service'),
  test('test'),
  message('message'),
  extra('extra'),
  productComment('product_comment'),
  serviceComment('service_comment'),
  referral('referral'),

  // For staff, about something in the panel.
  staffBooking('staff_booking'),
  staffOrder('staff_order'),
  staffComment('staff_comment'),
  staffReview('staff_review'),
  staffRequest('staff_request'),
  staffSecurity('staff_security'),

  /// A kind added after this version of the app.
  other('other');

  const NotificationType(this.wireValue);

  factory NotificationType.of(String? wireValue) => values.firstWhere(
    (type) => type.wireValue == wireValue,
    orElse: () => other,
  );

  final String wireValue;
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
