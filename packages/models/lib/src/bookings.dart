import 'package:freezed_annotation/freezed_annotation.dart';

import 'booking_status.dart';
import 'catalog.dart';
import 'people.dart';

part 'bookings.freezed.dart';
part 'bookings.g.dart';

Object? _picture(Map<dynamic, dynamic> row, String _) =>
    firstPicture(row['services'], 'service_images');

/// A booked service as it was at the time.
@freezed
abstract class BookedService with _$BookedService {
  const factory BookedService({
    required String id,
    required String serviceId,
    required String nameAr,
    String? nameEn,
    required int price,
    @Default(false) bool priceIsStarting,
    required int durationMinutes,
    @Default(false) bool countsForLoyalty,

    /// Null once the service is gone.
    @JsonKey(readValue: _picture, includeToJson: false) String? imagePath,
  }) = _BookedService;

  factory BookedService.fromJson(Map<String, dynamic> json) =>
      _$BookedServiceFromJson(json);
}

@freezed
abstract class BookingEvent with _$BookingEvent {
  const factory BookingEvent({
    required BookingStatus status,
    String? note,
    required DateTime createdAt,
  }) = _BookingEvent;

  factory BookingEvent.fromJson(Map<String, dynamic> json) =>
      _$BookingEventFromJson(json);
}

@JsonEnum()
enum ExtraStatus { waiting, accepted, declined, withdrawn }

/// Work found necessary later, done only if the customer agrees to its price.
@freezed
abstract class BookingExtra with _$BookingExtra {
  const factory BookingExtra({
    required String id,
    required String name,
    String? note,
    required int price,
    required ExtraStatus status,
    required DateTime createdAt,
  }) = _BookingExtra;

  factory BookingExtra.fromJson(Map<String, dynamic> json) =>
      _$BookingExtraFromJson(json);
}

@freezed
abstract class Booking with _$Booking {
  const factory Booking({
    required String id,
    required int bookingNumber,
    required DateTime startsAt,
    required DateTime endsAt,
    required BookingStatus status,
    @Default(false) bool useReward,
    String? customerNote,
    String? cancelReason,
    @JsonKey(name: 'vehicles') Vehicle? vehicle,

    /// Loaded for the panel only.
    @JsonKey(name: 'profiles') Profile? customer,
    @JsonKey(name: 'booking_services')
    @Default(<BookedService>[])
    List<BookedService> services,
    @JsonKey(name: 'booking_status_history')
    @Default(<BookingEvent>[])
    List<BookingEvent> history,
    @JsonKey(name: 'booking_extras')
    @Default(<BookingExtra>[])
    List<BookingExtra> extras,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) =>
      _$BookingFromJson(json);
}

@freezed
abstract class BookingSettings with _$BookingSettings {
  const factory BookingSettings({
    required int capacity,
    int? maxBookingsPerDay,
    required int maxActivePerCustomer,
    required int slotIntervalMinutes,
    required int minNoticeMinutes,
    required int maxDaysAhead,
    required int cancelCutoffMinutes,
  }) = _BookingSettings;

  factory BookingSettings.fromJson(Map<String, dynamic> json) =>
      _$BookingSettingsFromJson(json);
}

/// One open period of a weekday, where 0 is Sunday. Times are `HH:mm:ss`.
@freezed
abstract class BusinessHours with _$BusinessHours {
  const factory BusinessHours({
    required String id,
    required int weekday,
    required String opensAt,
    required String closesAt,
  }) = _BusinessHours;

  factory BusinessHours.fromJson(Map<String, dynamic> json) =>
      _$BusinessHoursFromJson(json);
}

@freezed
abstract class Holiday with _$Holiday {
  const factory Holiday({
    required String id,
    required DateTime startsOn,
    required DateTime endsOn,
    required String nameAr,
    String? nameEn,
  }) = _Holiday;

  factory Holiday.fromJson(Map<String, dynamic> json) =>
      _$HolidayFromJson(json);
}
