import 'package:freezed_annotation/freezed_annotation.dart';

import 'people.dart';

part 'loyalty.freezed.dart';
part 'loyalty.g.dart';

/// Work done and paid for, booked or not.
@freezed
abstract class ServiceRecord with _$ServiceRecord {
  const factory ServiceRecord({
    required String id,
    required String nameAr,
    String? nameEn,
    required int amountPaid,
    required DateTime performedAt,
    DateTime? voidedAt,
    String? voidReason,
    @JsonKey(name: 'vehicles') Vehicle? vehicle,
  }) = _ServiceRecord;

  factory ServiceRecord.fromJson(Map<String, dynamic> json) =>
      _$ServiceRecordFromJson(json);
}

@JsonEnum()
enum RewardStatus { available, redeemed, voided }

@freezed
abstract class LoyaltyReward with _$LoyaltyReward {
  const factory LoyaltyReward({
    required String id,
    required RewardStatus status,
    required DateTime earnedAt,
    DateTime? redeemedAt,
  }) = _LoyaltyReward;

  factory LoyaltyReward.fromJson(Map<String, dynamic> json) =>
      _$LoyaltyRewardFromJson(json);
}

/// Where a customer stands in the programme.
@freezed
abstract class LoyaltyStatus with _$LoyaltyStatus {
  const factory LoyaltyStatus({
    /// Paid oil changes since the last reward.
    required int punches,
    required int target,
    @Default(<LoyaltyReward>[]) List<LoyaltyReward> rewards,
  }) = _LoyaltyStatus;

  const LoyaltyStatus._();

  factory LoyaltyStatus.fromJson(Map<String, dynamic> json) =>
      _$LoyaltyStatusFromJson(json);

  int get remaining => (target - punches).clamp(0, target);

  int get availableRewards =>
      rewards.where((r) => r.status == RewardStatus.available).length;
}
