// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryItem _$InventoryItemFromJson(Map<String, dynamic> json) =>
    _InventoryItem(
      productId: json['product_id'] as String,
      quantity: (json['quantity'] as num).toInt(),
      lowStockThreshold: (json['low_stock_threshold'] as num).toInt(),
      product: Product.fromJson(json['products'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InventoryItemToJson(_InventoryItem instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'quantity': instance.quantity,
      'low_stock_threshold': instance.lowStockThreshold,
      'products': instance.product.toJson(),
    };

_InventoryMovement _$InventoryMovementFromJson(Map<String, dynamic> json) =>
    _InventoryMovement(
      id: (json['id'] as num).toInt(),
      delta: (json['delta'] as num).toInt(),
      quantityAfter: (json['quantity_after'] as num).toInt(),
      reason: $enumDecode(_$StockReasonEnumMap, json['reason']),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$InventoryMovementToJson(_InventoryMovement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'delta': instance.delta,
      'quantity_after': instance.quantityAfter,
      'reason': _$StockReasonEnumMap[instance.reason]!,
      'note': instance.note,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$StockReasonEnumMap = {
  StockReason.initial: 'initial',
  StockReason.restock: 'restock',
  StockReason.adjustment: 'adjustment',
  StockReason.orderConfirmed: 'order_confirmed',
  StockReason.orderCancelled: 'order_cancelled',
};

_PendingStockChange _$PendingStockChangeFromJson(Map<String, dynamic> json) =>
    _PendingStockChange(
      requestId: json['request_id'] as String,
      productId: json['product_id'] as String,
      productName: json['product_name'] as String,
      delta: (json['delta'] as num).toInt(),
      reason: $enumDecode(_$StockReasonEnumMap, json['reason']),
      note: json['note'] as String?,
      refusal: json['refusal'] as String?,
    );

Map<String, dynamic> _$PendingStockChangeToJson(_PendingStockChange instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'product_id': instance.productId,
      'product_name': instance.productName,
      'delta': instance.delta,
      'reason': _$StockReasonEnumMap[instance.reason]!,
      'note': instance.note,
      'refusal': instance.refusal,
    };

_ResetRequest _$ResetRequestFromJson(Map<String, dynamic> json) =>
    _ResetRequest(
      id: json['id'] as String,
      phone: json['phone'] as String,
      status: $enumDecode(_$ResetStatusEnumMap, json['status']),
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ResetRequestToJson(_ResetRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'status': _$ResetStatusEnumMap[instance.status]!,
      'expires_at': instance.expiresAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$ResetStatusEnumMap = {
  ResetStatus.pending: 'pending',
  ResetStatus.issued: 'issued',
  ResetStatus.used: 'used',
  ResetStatus.expired: 'expired',
  ResetStatus.rejected: 'rejected',
};

_IssuedCode _$IssuedCodeFromJson(Map<String, dynamic> json) => _IssuedCode(
  code: json['code'] as String,
  phone: json['phone'] as String,
  expiresAt: DateTime.parse(json['expires_at'] as String),
);

Map<String, dynamic> _$IssuedCodeToJson(_IssuedCode instance) =>
    <String, dynamic>{
      'code': instance.code,
      'phone': instance.phone,
      'expires_at': instance.expiresAt.toIso8601String(),
    };

_Revenue _$RevenueFromJson(Map<String, dynamic> json) => _Revenue(
  products: (json['products'] as num).toInt(),
  delivery: (json['delivery'] as num).toInt(),
  services: (json['services'] as num).toInt(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$RevenueToJson(_Revenue instance) => <String, dynamic>{
  'products': instance.products,
  'delivery': instance.delivery,
  'services': instance.services,
  'total': instance.total,
};

_Dashboard _$DashboardFromJson(Map<String, dynamic> json) => _Dashboard(
  revenue: json['revenue'] == null
      ? null
      : Revenue.fromJson(json['revenue'] as Map<String, dynamic>),
  ordersByStatus: Map<String, int>.from(json['orders_by_status'] as Map),
  bookingsByStatus: Map<String, int>.from(json['bookings_by_status'] as Map),
  newCustomers: (json['new_customers'] as num).toInt(),
  totalCustomers: (json['total_customers'] as num).toInt(),
  ordersWaiting: (json['orders_waiting'] as num).toInt(),
  bookingsWaiting: (json['bookings_waiting'] as num).toInt(),
  passwordRequestsWaiting: (json['password_requests_waiting'] as num).toInt(),
  lowStockProducts: (json['low_stock_products'] as num).toInt(),
);

Map<String, dynamic> _$DashboardToJson(_Dashboard instance) =>
    <String, dynamic>{
      'revenue': instance.revenue?.toJson(),
      'orders_by_status': instance.ordersByStatus,
      'bookings_by_status': instance.bookingsByStatus,
      'new_customers': instance.newCustomers,
      'total_customers': instance.totalCustomers,
      'orders_waiting': instance.ordersWaiting,
      'bookings_waiting': instance.bookingsWaiting,
      'password_requests_waiting': instance.passwordRequestsWaiting,
      'low_stock_products': instance.lowStockProducts,
    };

_DailyReport _$DailyReportFromJson(Map<String, dynamic> json) => _DailyReport(
  day: DateTime.parse(json['day'] as String),
  ordersCompleted: (json['orders_completed'] as num).toInt(),
  productsRevenue: (json['products_revenue'] as num).toInt(),
  deliveryRevenue: (json['delivery_revenue'] as num).toInt(),
  servicesCompleted: (json['services_completed'] as num).toInt(),
  servicesRevenue: (json['services_revenue'] as num).toInt(),
);

Map<String, dynamic> _$DailyReportToJson(_DailyReport instance) =>
    <String, dynamic>{
      'day': instance.day.toIso8601String(),
      'orders_completed': instance.ordersCompleted,
      'products_revenue': instance.productsRevenue,
      'delivery_revenue': instance.deliveryRevenue,
      'services_completed': instance.servicesCompleted,
      'services_revenue': instance.servicesRevenue,
    };

_TopItem _$TopItemFromJson(Map<String, dynamic> json) => _TopItem(
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  count: (_count(json, 'count') as num).toInt(),
  revenue: (json['revenue'] as num).toInt(),
);

Map<String, dynamic> _$TopItemToJson(_TopItem instance) => <String, dynamic>{
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
  'count': instance.count,
  'revenue': instance.revenue,
};

_AuditEntry _$AuditEntryFromJson(Map<String, dynamic> json) => _AuditEntry(
  id: (json['id'] as num).toInt(),
  action: json['action'] as String,
  entityType: json['entity_type'] as String,
  entityId: json['entity_id'] as String?,
  actorId: json['actor_id'] as String?,
  actorName: json['actor_name'] as String?,
  label: json['label'] as String?,
  changes:
      (json['changes'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as List<dynamic>),
      ) ??
      const <String, List<Object?>>{},
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$AuditEntryToJson(_AuditEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'action': instance.action,
      'entity_type': instance.entityType,
      'entity_id': instance.entityId,
      'actor_id': instance.actorId,
      'actor_name': instance.actorName,
      'label': instance.label,
      'changes': instance.changes,
      'created_at': instance.createdAt.toIso8601String(),
    };

_StaffMember _$StaffMemberFromJson(Map<String, dynamic> json) => _StaffMember(
  userId: json['user_id'] as String,
  fullName: json['full_name'] as String?,
  phone: json['phone'] as String?,
  isOwner: json['is_owner'] as bool? ?? false,
  isActive: json['is_active'] as bool? ?? true,
  permissions:
      (json['permissions'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$StaffAreaEnumMap, e))
          .toList() ??
      const <StaffArea>[],
  lastSeenAt: json['last_seen_at'] == null
      ? null
      : DateTime.parse(json['last_seen_at'] as String),
);

Map<String, dynamic> _$StaffMemberToJson(_StaffMember instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'full_name': instance.fullName,
      'phone': instance.phone,
      'is_owner': instance.isOwner,
      'is_active': instance.isActive,
      'permissions': instance.permissions
          .map((e) => _$StaffAreaEnumMap[e]!)
          .toList(),
      'last_seen_at': instance.lastSeenAt?.toIso8601String(),
    };

const _$StaffAreaEnumMap = {
  StaffArea.bookings: 'bookings',
  StaffArea.orders: 'orders',
  StaffArea.customers: 'customers',
  StaffArea.catalog: 'catalog',
  StaffArea.offers: 'offers',
  StaffArea.comments: 'comments',
  StaffArea.reports: 'reports',
  StaffArea.settings: 'settings',
};

_AccountSession _$AccountSessionFromJson(Map<String, dynamic> json) =>
    _AccountSession(
      id: json['id'] as String,
      device: json['device'] as String,
      ip: json['ip'] as String?,
      startedAt: DateTime.parse(json['started_at'] as String),
      lastSeenAt: DateTime.parse(json['last_seen_at'] as String),
      isCurrent: json['is_current'] as bool? ?? false,
    );

Map<String, dynamic> _$AccountSessionToJson(_AccountSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'device': instance.device,
      'ip': instance.ip,
      'started_at': instance.startedAt.toIso8601String(),
      'last_seen_at': instance.lastSeenAt.toIso8601String(),
      'is_current': instance.isCurrent,
    };

_PushAttempt _$PushAttemptFromJson(Map<String, dynamic> json) => _PushAttempt(
  attempt: (json['attempt'] as num).toInt(),
  status: $enumDecode(_$PushStateEnumMap, json['status']),
  errorCode: json['error_code'] as String?,
);

Map<String, dynamic> _$PushAttemptToJson(_PushAttempt instance) =>
    <String, dynamic>{
      'attempt': instance.attempt,
      'status': _$PushStateEnumMap[instance.status]!,
      'error_code': instance.errorCode,
    };

const _$PushStateEnumMap = {
  PushState.queued: 'queued',
  PushState.accepted: 'accepted',
  PushState.delivered: 'delivered',
  PushState.failed: 'failed',
};

_SentNotification _$SentNotificationFromJson(Map<String, dynamic> json) =>
    _SentNotification(
      id: json['id'] as String,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      titleAr: json['title_ar'] as String,
      titleEn: json['title_en'] as String,
      bodyAr: json['body_ar'] as String,
      bodyEn: json['body_en'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      customer: json['profiles'] == null
          ? null
          : Profile.fromJson(json['profiles'] as Map<String, dynamic>),
      attempts:
          (json['notification_logs'] as List<dynamic>?)
              ?.map((e) => PushAttempt.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PushAttempt>[],
    );

Map<String, dynamic> _$SentNotificationToJson(_SentNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'body_ar': instance.bodyAr,
      'body_en': instance.bodyEn,
      'created_at': instance.createdAt.toIso8601String(),
      'profiles': instance.customer?.toJson(),
      'notification_logs': instance.attempts.map((e) => e.toJson()).toList(),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.booking: 'booking',
  NotificationType.order: 'order',
  NotificationType.loyalty: 'loyalty',
  NotificationType.offer: 'offer',
  NotificationType.reminder: 'reminder',
  NotificationType.product: 'product',
  NotificationType.service: 'service',
  NotificationType.test: 'test',
  NotificationType.message: 'message',
  NotificationType.extra: 'extra',
  NotificationType.productComment: 'product_comment',
  NotificationType.serviceComment: 'service_comment',
  NotificationType.referral: 'referral',
  NotificationType.staffBooking: 'staff_booking',
  NotificationType.staffOrder: 'staff_order',
  NotificationType.staffComment: 'staff_comment',
  NotificationType.staffReview: 'staff_review',
  NotificationType.staffRequest: 'staff_request',
  NotificationType.staffSecurity: 'staff_security',
  NotificationType.other: 'other',
};

_Audience _$AudienceFromJson(Map<String, dynamic> json) => _Audience(
  to: $enumDecode(_$AudienceGroupEnumMap, json['to']),
  makeId: json['make_id'] as String?,
  level: $enumDecodeNullable(_$LevelIdEnumMap, json['level']),
  days: (json['days'] as num?)?.toInt(),
  ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$AudienceToJson(_Audience instance) => <String, dynamic>{
  'to': _$AudienceGroupEnumMap[instance.to]!,
  'make_id': instance.makeId,
  'level': _$LevelIdEnumMap[instance.level],
  'days': instance.days,
  'ids': instance.ids,
};

const _$AudienceGroupEnumMap = {
  AudienceGroup.all: 'all',
  AudienceGroup.make: 'make',
  AudienceGroup.level: 'level',
  AudienceGroup.away: 'away',
  AudienceGroup.newcomers: 'new',
  AudienceGroup.people: 'people',
};

const _$LevelIdEnumMap = {
  LevelId.silver: 'silver',
  LevelId.gold: 'gold',
  LevelId.diamond: 'diamond',
};

_BroadcastPreview _$BroadcastPreviewFromJson(Map<String, dynamic> json) =>
    _BroadcastPreview(
      count: (json['count'] as num).toInt(),
      notAgreed: (json['not_agreed'] as num).toInt(),
    );

Map<String, dynamic> _$BroadcastPreviewToJson(_BroadcastPreview instance) =>
    <String, dynamic>{
      'count': instance.count,
      'not_agreed': instance.notAgreed,
    };

_Broadcast _$BroadcastFromJson(Map<String, dynamic> json) => _Broadcast(
  id: json['id'] as String,
  kind: $enumDecode(_$BroadcastKindEnumMap, json['kind']),
  title: json['title'] as String,
  body: json['body'] as String,
  audience: Audience.fromJson(json['audience'] as Map<String, dynamic>),
  recipients: (json['recipients'] as num).toInt(),
  readCount: (json['read_count'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$BroadcastToJson(_Broadcast instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$BroadcastKindEnumMap[instance.kind]!,
      'title': instance.title,
      'body': instance.body,
      'audience': instance.audience.toJson(),
      'recipients': instance.recipients,
      'read_count': instance.readCount,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$BroadcastKindEnumMap = {
  BroadcastKind.greeting: 'greeting',
  BroadcastKind.offer: 'offer',
  BroadcastKind.product: 'product',
  BroadcastKind.service: 'service',
};
