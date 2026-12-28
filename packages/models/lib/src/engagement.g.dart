// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engagement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OilReminder _$OilReminderFromJson(Map<String, dynamic> json) => _OilReminder(
  id: json['id'] as String,
  vehicleId: json['vehicle_id'] as String?,
  changedOn: DateTime.parse(json['changed_on'] as String),
  dueOn: DateTime.parse(json['due_on'] as String),
  isEnabled: json['is_enabled'] as bool,
  vehicle: json['vehicles'] == null
      ? null
      : Vehicle.fromJson(json['vehicles'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OilReminderToJson(_OilReminder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicle_id': instance.vehicleId,
      'changed_on': instance.changedOn.toIso8601String(),
      'due_on': instance.dueOn.toIso8601String(),
      'is_enabled': instance.isEnabled,
      'vehicles': instance.vehicle?.toJson(),
    };

_Review _$ReviewFromJson(Map<String, dynamic> json) => _Review(
  id: json['id'] as String,
  bookingId: json['booking_id'] as String?,
  orderId: json['order_id'] as String?,
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  customer: json['profiles'] == null
      ? null
      : Profile.fromJson(json['profiles'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ReviewToJson(_Review instance) => <String, dynamic>{
  'id': instance.id,
  'booking_id': instance.bookingId,
  'order_id': instance.orderId,
  'rating': instance.rating,
  'comment': instance.comment,
  'created_at': instance.createdAt.toIso8601String(),
  'profiles': instance.customer?.toJson(),
};

_Comment _$CommentFromJson(Map<String, dynamic> json) => _Comment(
  id: json['id'] as String,
  parentId: json['parent_id'] as String?,
  authorName: json['author_name'] as String?,
  avatarPath: json['avatar_path'] as String?,
  byStaff: json['by_staff'] as bool? ?? false,
  isMine: json['is_mine'] as bool? ?? false,
  body: json['body'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$CommentToJson(_Comment instance) => <String, dynamic>{
  'id': instance.id,
  'parent_id': instance.parentId,
  'author_name': instance.authorName,
  'avatar_path': instance.avatarPath,
  'by_staff': instance.byStaff,
  'is_mine': instance.isMine,
  'body': instance.body,
  'created_at': instance.createdAt.toIso8601String(),
};

_PanelComment _$PanelCommentFromJson(Map<String, dynamic> json) =>
    _PanelComment(
      id: json['id'] as String,
      parentId: json['parent_id'] as String?,
      productId: json['product_id'] as String?,
      serviceId: json['service_id'] as String?,
      byStaff: json['by_staff'] as bool? ?? false,
      body: json['body'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      customer: json['profiles'] == null
          ? null
          : Profile.fromJson(json['profiles'] as Map<String, dynamic>),
      subject: CommentSubject.fromJson(
        _subject(json, 'subject') as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PanelCommentToJson(_PanelComment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parent_id': instance.parentId,
      'product_id': instance.productId,
      'service_id': instance.serviceId,
      'by_staff': instance.byStaff,
      'body': instance.body,
      'created_at': instance.createdAt.toIso8601String(),
      'profiles': instance.customer?.toJson(),
      'subject': instance.subject.toJson(),
    };

_CommentSubject _$CommentSubjectFromJson(Map<String, dynamic> json) =>
    _CommentSubject(
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String?,
      commentsOpen: json['comments_open'] as bool? ?? true,
    );

Map<String, dynamic> _$CommentSubjectToJson(_CommentSubject instance) =>
    <String, dynamic>{
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'comments_open': instance.commentsOpen,
    };

_PersonalCoupon _$PersonalCouponFromJson(Map<String, dynamic> json) =>
    _PersonalCoupon(
      code: json['code'] as String,
      amount: (json['amount'] as num?)?.toInt(),
      percent: (json['percent'] as num?)?.toInt(),
      endsAt: json['ends_at'] == null
          ? null
          : DateTime.parse(json['ends_at'] as String),
    );

Map<String, dynamic> _$PersonalCouponToJson(_PersonalCoupon instance) =>
    <String, dynamic>{
      'code': instance.code,
      'amount': instance.amount,
      'percent': instance.percent,
      'ends_at': instance.endsAt?.toIso8601String(),
    };

_Coupon _$CouponFromJson(Map<String, dynamic> json) => _Coupon(
  id: json['id'] as String,
  code: json['code'] as String,
  percent: (json['percent'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toInt(),
  maxDiscount: (json['max_discount'] as num?)?.toInt(),
  minSubtotal: (json['min_subtotal'] as num?)?.toInt() ?? 0,
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: json['ends_at'] == null
      ? null
      : DateTime.parse(json['ends_at'] as String),
  maxUses: (json['max_uses'] as num?)?.toInt(),
  maxUsesPerCustomer: (json['max_uses_per_customer'] as num?)?.toInt() ?? 1,
  isActive: json['is_active'] as bool? ?? true,
  uses: (json['uses'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CouponToJson(_Coupon instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'percent': instance.percent,
  'amount': instance.amount,
  'max_discount': instance.maxDiscount,
  'min_subtotal': instance.minSubtotal,
  'starts_at': instance.startsAt.toIso8601String(),
  'ends_at': instance.endsAt?.toIso8601String(),
  'max_uses': instance.maxUses,
  'max_uses_per_customer': instance.maxUsesPerCustomer,
  'is_active': instance.isActive,
};
