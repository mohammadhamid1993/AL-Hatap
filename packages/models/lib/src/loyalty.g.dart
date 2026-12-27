// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loyalty.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceRecord _$ServiceRecordFromJson(Map<String, dynamic> json) =>
    _ServiceRecord(
      id: json['id'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String?,
      amountPaid: (json['amount_paid'] as num).toInt(),
      performedAt: DateTime.parse(json['performed_at'] as String),
      voidedAt: json['voided_at'] == null
          ? null
          : DateTime.parse(json['voided_at'] as String),
      voidReason: json['void_reason'] as String?,
      vehicle: json['vehicles'] == null
          ? null
          : Vehicle.fromJson(json['vehicles'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ServiceRecordToJson(_ServiceRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'amount_paid': instance.amountPaid,
      'performed_at': instance.performedAt.toIso8601String(),
      'voided_at': instance.voidedAt?.toIso8601String(),
      'void_reason': instance.voidReason,
      'vehicles': instance.vehicle?.toJson(),
    };

_LoyaltyReward _$LoyaltyRewardFromJson(Map<String, dynamic> json) =>
    _LoyaltyReward(
      id: json['id'] as String,
      status: $enumDecode(_$RewardStatusEnumMap, json['status']),
      earnedAt: DateTime.parse(json['earned_at'] as String),
      redeemedAt: json['redeemed_at'] == null
          ? null
          : DateTime.parse(json['redeemed_at'] as String),
    );

Map<String, dynamic> _$LoyaltyRewardToJson(_LoyaltyReward instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$RewardStatusEnumMap[instance.status]!,
      'earned_at': instance.earnedAt.toIso8601String(),
      'redeemed_at': instance.redeemedAt?.toIso8601String(),
    };

const _$RewardStatusEnumMap = {
  RewardStatus.available: 'available',
  RewardStatus.redeemed: 'redeemed',
  RewardStatus.voided: 'voided',
};

_LoyaltyStatus _$LoyaltyStatusFromJson(Map<String, dynamic> json) =>
    _LoyaltyStatus(
      punches: (json['punches'] as num).toInt(),
      target: (json['target'] as num).toInt(),
      rewards:
          (json['rewards'] as List<dynamic>?)
              ?.map((e) => LoyaltyReward.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LoyaltyReward>[],
    );

Map<String, dynamic> _$LoyaltyStatusToJson(_LoyaltyStatus instance) =>
    <String, dynamic>{
      'punches': instance.punches,
      'target': instance.target,
      'rewards': instance.rewards.map((e) => e.toJson()).toList(),
    };
