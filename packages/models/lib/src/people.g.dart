// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Profile _$ProfileFromJson(Map<String, dynamic> json) => _Profile(
  id: json['id'] as String,
  userId: json['user_id'] as String?,
  fullName: json['full_name'] as String?,
  phone: json['phone'] as String?,
  marketingOptIn: json['marketing_opt_in'] as bool? ?? false,
  isBlocked: json['is_blocked'] as bool? ?? false,
  avatarPath: json['avatar_path'] as String?,
  referralCode: json['referral_code'] as String?,
  visits: (json['visits'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$ProfileToJson(_Profile instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'full_name': instance.fullName,
  'phone': instance.phone,
  'marketing_opt_in': instance.marketingOptIn,
  'is_blocked': instance.isBlocked,
  'avatar_path': instance.avatarPath,
  'referral_code': instance.referralCode,
  'visits': instance.visits,
  'created_at': instance.createdAt.toIso8601String(),
};

_VehicleMake _$VehicleMakeFromJson(Map<String, dynamic> json) => _VehicleMake(
  id: json['id'] as String,
  nameEn: json['name_en'] as String,
  nameAr: json['name_ar'] as String,
);

Map<String, dynamic> _$VehicleMakeToJson(_VehicleMake instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
    };

_VehicleModel _$VehicleModelFromJson(Map<String, dynamic> json) =>
    _VehicleModel(
      id: json['id'] as String,
      makeId: json['make_id'] as String,
      nameEn: json['name_en'] as String,
      nameAr: json['name_ar'] as String,
    );

Map<String, dynamic> _$VehicleModelToJson(_VehicleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'make_id': instance.makeId,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
    };

_Vehicle _$VehicleFromJson(Map<String, dynamic> json) => _Vehicle(
  id: json['id'] as String,
  makeId: json['make_id'] as String?,
  modelId: json['model_id'] as String?,
  otherMake: json['other_make'] as String?,
  otherModel: json['other_model'] as String?,
  year: (json['year'] as num).toInt(),
  plateNumber: json['plate_number'] as String,
  imagePath: json['image_path'] as String?,
  make: json['vehicle_makes'] == null
      ? null
      : VehicleMake.fromJson(json['vehicle_makes'] as Map<String, dynamic>),
  model: json['vehicle_models'] == null
      ? null
      : VehicleModel.fromJson(json['vehicle_models'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VehicleToJson(_Vehicle instance) => <String, dynamic>{
  'id': instance.id,
  'make_id': instance.makeId,
  'model_id': instance.modelId,
  'other_make': instance.otherMake,
  'other_model': instance.otherModel,
  'year': instance.year,
  'plate_number': instance.plateNumber,
  'image_path': instance.imagePath,
  'vehicle_makes': instance.make?.toJson(),
  'vehicle_models': instance.model?.toJson(),
};

_VehicleDraft _$VehicleDraftFromJson(Map<String, dynamic> json) =>
    _VehicleDraft(
      makeId: json['make_id'] as String?,
      modelId: json['model_id'] as String?,
      otherMake: json['other_make'] as String?,
      otherModel: json['other_model'] as String?,
      year: (json['year'] as num).toInt(),
      plateNumber: json['plate_number'] as String,
      imagePath: json['image_path'] as String?,
    );

Map<String, dynamic> _$VehicleDraftToJson(_VehicleDraft instance) =>
    <String, dynamic>{
      'make_id': instance.makeId,
      'model_id': instance.modelId,
      'other_make': instance.otherMake,
      'other_model': instance.otherModel,
      'year': instance.year,
      'plate_number': instance.plateNumber,
      'image_path': instance.imagePath,
    };
