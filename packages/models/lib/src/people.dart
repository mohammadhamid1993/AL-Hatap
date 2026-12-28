import 'package:freezed_annotation/freezed_annotation.dart';

part 'people.freezed.dart';
part 'people.g.dart';

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String id,

    /// Null for customers without an account.
    String? userId,

    /// Null once the account is deleted.
    String? fullName,
    String? phone,
    @Default(false) bool marketingOptIn,
    @Default(false) bool isBlocked,

    /// In the public `avatars` bucket.
    String? avatarPath,

    /// What friends enter to say who invited them.
    String? referralCode,

    /// Days on which work was done.
    @Default(0) int visits,
    required DateTime createdAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}

@freezed
abstract class VehicleMake with _$VehicleMake {
  const factory VehicleMake({
    required String id,
    required String nameEn,
    required String nameAr,
  }) = _VehicleMake;

  factory VehicleMake.fromJson(Map<String, dynamic> json) =>
      _$VehicleMakeFromJson(json);
}

@freezed
abstract class VehicleModel with _$VehicleModel {
  const factory VehicleModel({
    required String id,
    required String makeId,
    required String nameEn,
    required String nameAr,
  }) = _VehicleModel;

  factory VehicleModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleModelFromJson(json);
}

/// A make or model is either from the list or typed by the customer.
@freezed
abstract class Vehicle with _$Vehicle {
  const factory Vehicle({
    required String id,
    String? makeId,
    String? modelId,
    String? otherMake,
    String? otherModel,
    required int year,
    required String plateNumber,
    String? imagePath,
    @JsonKey(name: 'vehicle_makes') VehicleMake? make,
    @JsonKey(name: 'vehicle_models') VehicleModel? model,
  }) = _Vehicle;

  factory Vehicle.fromJson(Map<String, dynamic> json) =>
      _$VehicleFromJson(json);
}

/// What the vehicle form submits.
@freezed
abstract class VehicleDraft with _$VehicleDraft {
  const factory VehicleDraft({
    String? makeId,
    String? modelId,
    String? otherMake,
    String? otherModel,
    required int year,
    required String plateNumber,
    String? imagePath,
  }) = _VehicleDraft;

  factory VehicleDraft.fromJson(Map<String, dynamic> json) =>
      _$VehicleDraftFromJson(json);
}
