// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookedService _$BookedServiceFromJson(Map<String, dynamic> json) =>
    _BookedService(
      id: json['id'] as String,
      serviceId: json['service_id'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String?,
      price: (json['price'] as num).toInt(),
      priceIsStarting: json['price_is_starting'] as bool? ?? false,
      durationMinutes: (json['duration_minutes'] as num).toInt(),
      countsForLoyalty: json['counts_for_loyalty'] as bool? ?? false,
      imagePath: _picture(json, 'image_path') as String?,
    );

Map<String, dynamic> _$BookedServiceToJson(_BookedService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'service_id': instance.serviceId,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'price': instance.price,
      'price_is_starting': instance.priceIsStarting,
      'duration_minutes': instance.durationMinutes,
      'counts_for_loyalty': instance.countsForLoyalty,
    };

_BookingEvent _$BookingEventFromJson(Map<String, dynamic> json) =>
    _BookingEvent(
      status: $enumDecode(_$BookingStatusEnumMap, json['status']),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$BookingEventToJson(_BookingEvent instance) =>
    <String, dynamic>{
      'status': _$BookingStatusEnumMap[instance.status]!,
      'note': instance.note,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$BookingStatusEnumMap = {
  BookingStatus.pending: 'pending',
  BookingStatus.confirmed: 'confirmed',
  BookingStatus.inProgress: 'in_progress',
  BookingStatus.completed: 'completed',
  BookingStatus.cancelled: 'cancelled',
};

_BookingExtra _$BookingExtraFromJson(Map<String, dynamic> json) =>
    _BookingExtra(
      id: json['id'] as String,
      name: json['name'] as String,
      note: json['note'] as String?,
      price: (json['price'] as num).toInt(),
      status: $enumDecode(_$ExtraStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$BookingExtraToJson(_BookingExtra instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'note': instance.note,
      'price': instance.price,
      'status': _$ExtraStatusEnumMap[instance.status]!,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$ExtraStatusEnumMap = {
  ExtraStatus.waiting: 'waiting',
  ExtraStatus.accepted: 'accepted',
  ExtraStatus.declined: 'declined',
  ExtraStatus.withdrawn: 'withdrawn',
};

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: json['id'] as String,
  bookingNumber: (json['booking_number'] as num).toInt(),
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: DateTime.parse(json['ends_at'] as String),
  status: $enumDecode(_$BookingStatusEnumMap, json['status']),
  useReward: json['use_reward'] as bool? ?? false,
  customerNote: json['customer_note'] as String?,
  cancelReason: json['cancel_reason'] as String?,
  vehicle: json['vehicles'] == null
      ? null
      : Vehicle.fromJson(json['vehicles'] as Map<String, dynamic>),
  customer: json['profiles'] == null
      ? null
      : Profile.fromJson(json['profiles'] as Map<String, dynamic>),
  services:
      (json['booking_services'] as List<dynamic>?)
          ?.map((e) => BookedService.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BookedService>[],
  history:
      (json['booking_status_history'] as List<dynamic>?)
          ?.map((e) => BookingEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BookingEvent>[],
  extras:
      (json['booking_extras'] as List<dynamic>?)
          ?.map((e) => BookingExtra.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BookingExtra>[],
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'id': instance.id,
  'booking_number': instance.bookingNumber,
  'starts_at': instance.startsAt.toIso8601String(),
  'ends_at': instance.endsAt.toIso8601String(),
  'status': _$BookingStatusEnumMap[instance.status]!,
  'use_reward': instance.useReward,
  'customer_note': instance.customerNote,
  'cancel_reason': instance.cancelReason,
  'vehicles': instance.vehicle?.toJson(),
  'profiles': instance.customer?.toJson(),
  'booking_services': instance.services.map((e) => e.toJson()).toList(),
  'booking_status_history': instance.history.map((e) => e.toJson()).toList(),
  'booking_extras': instance.extras.map((e) => e.toJson()).toList(),
};

_BookingSettings _$BookingSettingsFromJson(Map<String, dynamic> json) =>
    _BookingSettings(
      capacity: (json['capacity'] as num).toInt(),
      maxBookingsPerDay: (json['max_bookings_per_day'] as num?)?.toInt(),
      maxActivePerCustomer: (json['max_active_per_customer'] as num).toInt(),
      slotIntervalMinutes: (json['slot_interval_minutes'] as num).toInt(),
      minNoticeMinutes: (json['min_notice_minutes'] as num).toInt(),
      maxDaysAhead: (json['max_days_ahead'] as num).toInt(),
      cancelCutoffMinutes: (json['cancel_cutoff_minutes'] as num).toInt(),
    );

Map<String, dynamic> _$BookingSettingsToJson(_BookingSettings instance) =>
    <String, dynamic>{
      'capacity': instance.capacity,
      'max_bookings_per_day': instance.maxBookingsPerDay,
      'max_active_per_customer': instance.maxActivePerCustomer,
      'slot_interval_minutes': instance.slotIntervalMinutes,
      'min_notice_minutes': instance.minNoticeMinutes,
      'max_days_ahead': instance.maxDaysAhead,
      'cancel_cutoff_minutes': instance.cancelCutoffMinutes,
    };

_BusinessHours _$BusinessHoursFromJson(Map<String, dynamic> json) =>
    _BusinessHours(
      id: json['id'] as String,
      weekday: (json['weekday'] as num).toInt(),
      opensAt: json['opens_at'] as String,
      closesAt: json['closes_at'] as String,
    );

Map<String, dynamic> _$BusinessHoursToJson(_BusinessHours instance) =>
    <String, dynamic>{
      'id': instance.id,
      'weekday': instance.weekday,
      'opens_at': instance.opensAt,
      'closes_at': instance.closesAt,
    };

_Holiday _$HolidayFromJson(Map<String, dynamic> json) => _Holiday(
  id: json['id'] as String,
  startsOn: DateTime.parse(json['starts_on'] as String),
  endsOn: DateTime.parse(json['ends_on'] as String),
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
);

Map<String, dynamic> _$HolidayToJson(_Holiday instance) => <String, dynamic>{
  'id': instance.id,
  'starts_on': instance.startsOn.toIso8601String(),
  'ends_on': instance.endsOn.toIso8601String(),
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
};
