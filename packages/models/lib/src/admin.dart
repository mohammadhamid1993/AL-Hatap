import 'package:freezed_annotation/freezed_annotation.dart';

import 'catalog.dart';
import 'people.dart';
import 'system.dart';

part 'admin.freezed.dart';
part 'admin.g.dart';

/// Stock of one product. Only the panel can read it.
@freezed
abstract class InventoryItem with _$InventoryItem {
  const factory InventoryItem({
    required String productId,
    required int quantity,
    required int lowStockThreshold,
    @JsonKey(name: 'products') required Product product,
  }) = _InventoryItem;

  const InventoryItem._();

  factory InventoryItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemFromJson(json);

  bool get isLow => quantity <= lowStockThreshold;
}

@JsonEnum(valueField: 'wireValue')
enum StockReason {
  initial('initial'),
  restock('restock'),
  adjustment('adjustment'),
  orderConfirmed('order_confirmed'),
  orderCancelled('order_cancelled');

  const StockReason(this.wireValue);

  final String wireValue;
}

@freezed
abstract class InventoryMovement with _$InventoryMovement {
  const factory InventoryMovement({
    required int id,
    required int delta,
    required int quantityAfter,
    required StockReason reason,
    String? note,
    required DateTime createdAt,
  }) = _InventoryMovement;

  factory InventoryMovement.fromJson(Map<String, dynamic> json) =>
      _$InventoryMovementFromJson(json);
}

/// A stock change made without a connection, waiting to be sent.
@freezed
abstract class PendingStockChange with _$PendingStockChange {
  const factory PendingStockChange({
    /// Makes sending it twice harmless.
    required String requestId,
    required String productId,
    required String productName,
    required int delta,
    required StockReason reason,
    String? note,

    /// Why the server refused it. Null while it has not been tried.
    String? refusal,
  }) = _PendingStockChange;

  factory PendingStockChange.fromJson(Map<String, dynamic> json) =>
      _$PendingStockChangeFromJson(json);
}

@JsonEnum()
enum ResetStatus { pending, issued, used, expired, rejected }

@freezed
abstract class ResetRequest with _$ResetRequest {
  const factory ResetRequest({
    required String id,
    required String phone,
    required ResetStatus status,
    DateTime? expiresAt,
    required DateTime createdAt,
  }) = _ResetRequest;

  factory ResetRequest.fromJson(Map<String, dynamic> json) =>
      _$ResetRequestFromJson(json);
}

/// A code to send to [phone] and nowhere else. It cannot be read again.
@freezed
abstract class IssuedCode with _$IssuedCode {
  const factory IssuedCode({
    required String code,
    required String phone,
    required DateTime expiresAt,
  }) = _IssuedCode;

  factory IssuedCode.fromJson(Map<String, dynamic> json) =>
      _$IssuedCodeFromJson(json);
}

/// Money received. Never profit: purchase costs are not recorded.
@freezed
abstract class Revenue with _$Revenue {
  const factory Revenue({
    required int products,
    required int delivery,
    required int services,
    required int total,
  }) = _Revenue;

  factory Revenue.fromJson(Map<String, dynamic> json) =>
      _$RevenueFromJson(json);
}

@freezed
abstract class Dashboard with _$Dashboard {
  const factory Dashboard({
    /// Null for staff who may not see reports.
    Revenue? revenue,

    /// Keyed by the statuses' wire values.
    required Map<String, int> ordersByStatus,
    required Map<String, int> bookingsByStatus,
    required int newCustomers,
    required int totalCustomers,
    required int ordersWaiting,
    required int bookingsWaiting,
    required int passwordRequestsWaiting,
    required int lowStockProducts,
  }) = _Dashboard;

  factory Dashboard.fromJson(Map<String, dynamic> json) =>
      _$DashboardFromJson(json);
}

@freezed
abstract class DailyReport with _$DailyReport {
  const factory DailyReport({
    required DateTime day,
    required int ordersCompleted,
    required int productsRevenue,
    required int deliveryRevenue,
    required int servicesCompleted,
    required int servicesRevenue,
  }) = _DailyReport;

  const DailyReport._();

  factory DailyReport.fromJson(Map<String, dynamic> json) =>
      _$DailyReportFromJson(json);

  int get total => productsRevenue + deliveryRevenue + servicesRevenue;
}

/// A best seller: a product with its quantity or a service with its times.
@freezed
abstract class TopItem with _$TopItem {
  const factory TopItem({
    required String nameAr,
    String? nameEn,
    @JsonKey(readValue: _count) required int count,
    required int revenue,
  }) = _TopItem;

  factory TopItem.fromJson(Map<String, dynamic> json) =>
      _$TopItemFromJson(json);
}

Object? _count(Map<dynamic, dynamic> json, String _) =>
    json['quantity'] ?? json['times'];

/// Something a person did, as the activity log keeps it.
@freezed
abstract class AuditEntry with _$AuditEntry {
  const factory AuditEntry({
    required int id,
    required String action,
    required String entityType,
    String? entityId,
    String? actorId,

    /// Null once that account is deleted.
    String? actorName,

    /// The name of what it was done to, where it has one.
    String? label,

    /// The old and the new value of each changed field.
    @Default(<String, List<Object?>>{}) Map<String, List<Object?>> changes,
    required DateTime createdAt,
  }) = _AuditEntry;

  factory AuditEntry.fromJson(Map<String, dynamic> json) =>
      _$AuditEntryFromJson(json);
}

/// Parts of the panel that staff can be let into. Owners see all of them.
@JsonEnum()
enum StaffArea {
  bookings,
  orders,
  customers,
  catalog,
  offers,
  comments,
  reports,
  settings,
}

/// Someone who may open the panel.
@freezed
abstract class StaffMember with _$StaffMember {
  const factory StaffMember({
    required String userId,
    String? fullName,
    String? phone,
    @Default(false) bool isOwner,
    @Default(true) bool isActive,
    @Default(<StaffArea>[]) List<StaffArea> permissions,
    DateTime? lastSeenAt,
  }) = _StaffMember;

  factory StaffMember.fromJson(Map<String, dynamic> json) =>
      _$StaffMemberFromJson(json);
}

/// A device where this account is signed in.
@freezed
abstract class AccountSession with _$AccountSession {
  const factory AccountSession({
    required String id,
    required String device,
    String? ip,
    required DateTime startedAt,
    required DateTime lastSeenAt,
    @Default(false) bool isCurrent,
  }) = _AccountSession;

  factory AccountSession.fromJson(Map<String, dynamic> json) =>
      _$AccountSessionFromJson(json);
}

@JsonEnum()
enum PushState { queued, accepted, delivered, failed }

/// One try at pushing a notification.
@freezed
abstract class PushAttempt with _$PushAttempt {
  const factory PushAttempt({
    required int attempt,
    required PushState status,
    String? errorCode,
  }) = _PushAttempt;

  factory PushAttempt.fromJson(Map<String, dynamic> json) =>
      _$PushAttemptFromJson(json);
}

/// A notification with how pushing it went, latest try first.
@freezed
abstract class SentNotification with _$SentNotification {
  const factory SentNotification({
    required String id,
    required NotificationType type,
    required String titleAr,
    required String titleEn,
    required String bodyAr,
    required String bodyEn,
    required DateTime createdAt,
    @JsonKey(name: 'profiles') Profile? customer,
    @JsonKey(name: 'notification_logs')
    @Default(<PushAttempt>[])
    List<PushAttempt> attempts,
  }) = _SentNotification;

  factory SentNotification.fromJson(Map<String, dynamic> json) =>
      _$SentNotificationFromJson(json);
}

/// What a notification the centre writes is about.
@JsonEnum()
enum BroadcastKind { greeting, offer, product, service }

@JsonEnum(valueField: 'wireValue')
enum AudienceGroup {
  all('all'),

  /// Owners of one make of car.
  make('make'),
  level('level'),

  /// Been here, but not for a while.
  away('away'),

  /// Never been here.
  newcomers('new'),

  /// Chosen by name.
  people('people');

  const AudienceGroup(this.wireValue);

  final String wireValue;
}

/// Whom a notification goes to. Each group uses one of the fields at most.
@freezed
abstract class Audience with _$Audience {
  const factory Audience({
    required AudienceGroup to,
    String? makeId,
    LevelId? level,
    int? days,
    List<String>? ids,
  }) = _Audience;

  factory Audience.fromJson(Map<String, dynamic> json) =>
      _$AudienceFromJson(json);
}

/// How many would be told, and how many of them did not agree to hear about
/// offers and so would not.
@freezed
abstract class BroadcastPreview with _$BroadcastPreview {
  const factory BroadcastPreview({required int count, required int notAgreed}) =
      _BroadcastPreview;

  factory BroadcastPreview.fromJson(Map<String, dynamic> json) =>
      _$BroadcastPreviewFromJson(json);
}

/// A notification the centre wrote and sent.
@freezed
abstract class Broadcast with _$Broadcast {
  const factory Broadcast({
    required String id,
    required BroadcastKind kind,
    required String title,
    required String body,
    required Audience audience,
    required int recipients,
    required int readCount,
    required DateTime createdAt,
  }) = _Broadcast;

  factory Broadcast.fromJson(Map<String, dynamic> json) =>
      _$BroadcastFromJson(json);
}
