import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

final adminAuthRepositoryProvider = Provider<AdminAuthRepository>(
  (ref) => AdminAuthRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);
final panelCatalogRepositoryProvider = Provider<PanelCatalogRepository>(
  (ref) => PanelCatalogRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
    ref.watch(keyValueStoreProvider),
  ),
);
final operationsRepositoryProvider = Provider<OperationsRepository>(
  (ref) => OperationsRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);
final centreRepositoryProvider = Provider<CentreRepository>(
  (ref) => CentreRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);

/// Null for someone who has not signed in.
final accessProvider = FutureProvider<AdminAccess?>((ref) async {
  if (ref.watch(userIdProvider) == null) return null;
  return ref.watch(adminAuthRepositoryProvider).access();
});

/// What the signed-in person may do.
final rightsProvider = FutureProvider<StaffRights>((ref) {
  ref.watch(userIdProvider);
  return ref.watch(adminAuthRepositoryProvider).rights();
});

extension StaffRightsOf on WidgetRef {
  /// False until it is known.
  bool may(StaffArea area) => watch(rightsProvider).value?.can(area) ?? false;

  bool get isOwner => watch(rightsProvider).value?.isOwner ?? false;
}

/// What happened that this person should know of, newest first.
final alertsProvider = FutureProvider<List<AppNotification>>((ref) async {
  final id = (await ref.watch(rightsProvider.future)).profileId;
  if (id == null) return const [];
  return ref.watch(adminAuthRepositoryProvider).alerts(id);
});

final staffProvider = FutureProvider.autoDispose<List<StaffMember>>(
  (ref) => ref.watch(adminAuthRepositoryProvider).staff(),
);
final sessionsProvider = FutureProvider.autoDispose<List<AccountSession>>(
  (ref) => ref.watch(adminAuthRepositoryProvider).sessions(),
);

/// Two calendar days in Baghdad, both included.
typedef Period = ({DateTime from, DateTime to});

final dashboardProvider = FutureProvider.autoDispose.family<Dashboard, Period>(
  (ref, period) =>
      ref.watch(centreRepositoryProvider).dashboard(period.from, period.to),
);
final dailyReportProvider = FutureProvider.autoDispose
    .family<List<DailyReport>, Period>(
      (ref, period) =>
          ref.watch(centreRepositoryProvider).daily(period.from, period.to),
    );
final topProductsProvider = FutureProvider.autoDispose
    .family<List<TopItem>, Period>(
      (ref, period) => ref
          .watch(centreRepositoryProvider)
          .topProducts(period.from, period.to),
    );
final topServicesProvider = FutureProvider.autoDispose
    .family<List<TopItem>, Period>(
      (ref, period) => ref
          .watch(centreRepositoryProvider)
          .topServices(period.from, period.to),
    );

final bookingsProvider = FutureProvider.autoDispose
    .family<List<Booking>, Period>(
      (ref, period) => ref
          .watch(operationsRepositoryProvider)
          .bookings(
            fromBaghdadTime(period.from),
            fromBaghdadTime(
              DateTime(period.to.year, period.to.month, period.to.day + 1),
            ),
          ),
    );
final freeTimesProvider = FutureProvider.autoDispose
    .family<List<DateTime>, ({String bookingId, DateTime day})>(
      (ref, of) => ref
          .watch(bookingRepositoryProvider)
          .rescheduleSlots(of.bookingId, of.day),
    );
final waitingBookingsProvider = FutureProvider.autoDispose<List<Booking>>(
  (ref) => ref.watch(operationsRepositoryProvider).waitingBookings(),
);
final bookingProvider = FutureProvider.autoDispose.family<Booking?, String>(
  (ref, id) => ref.watch(operationsRepositoryProvider).booking(id),
);
final orderProvider = FutureProvider.autoDispose.family<Order?, String>(
  (ref, id) => ref.watch(operationsRepositoryProvider).order(id),
);

enum OrderFilter {
  waiting([OrderStatus.pendingConfirmation]),
  active([
    OrderStatus.preparing,
    OrderStatus.readyForPickup,
    OrderStatus.outForDelivery,
  ]),
  ended([OrderStatus.completed, OrderStatus.rejected, OrderStatus.cancelled]),
  all([]);

  const OrderFilter(this.statuses);

  final List<OrderStatus> statuses;
}

/// Items loaded so far, and whether there are more.
class Paged<T> {
  const Paged(this.items, {required this.hasMore});

  final List<T> items;
  final bool hasMore;
}

/// Loads a list page by page. [id] recognises items that moved to the next page
/// because new ones came in before them.
abstract class PagedController<T> extends AsyncNotifier<Paged<T>> {
  int _page = 0;

  int get pageSize;
  String id(T item);
  Future<List<T>> load(int page);

  /// Loading again brings back as many pages as were open.
  @override
  Future<Paged<T>> build() async {
    var loaded = Paged<T>(const [], hasMore: true);
    final last = _page;
    for (_page = 0; ; _page++) {
      loaded = await _next(loaded.items);
      if (_page == last || !loaded.hasMore) return loaded;
    }
  }

  Future<Paged<T>> _next(List<T> before) async {
    final loaded = await load(_page);
    final known = before.map(id).toSet();
    return Paged([
      ...before,
      ...loaded.where((item) => !known.contains(id(item))),
    ], hasMore: loaded.length == pageSize);
  }

  Future<void> loadMore() async {
    _page++;
    try {
      state = AsyncData(await _next(state.requireValue.items));
    } on Object {
      _page--;
      rethrow;
    }
  }
}

final ordersProvider = AsyncNotifierProvider.autoDispose
    .family<OrdersController, Paged<Order>, OrderFilter>(OrdersController.new);

class OrdersController extends PagedController<Order> {
  OrdersController(this.filter);

  final OrderFilter filter;

  @override
  int get pageSize => OperationsRepository.pageSize;
  @override
  String id(Order item) => item.id;
  @override
  Future<List<Order>> load(int page) => ref
      .read(operationsRepositoryProvider)
      .orders(filter.statuses, page: page);
}

final customersProvider = AsyncNotifierProvider.autoDispose
    .family<CustomersController, Paged<Profile>, String>(
      CustomersController.new,
    );

class CustomersController extends PagedController<Profile> {
  CustomersController(this.text);

  final String text;

  @override
  int get pageSize => OperationsRepository.pageSize;
  @override
  String id(Profile item) => item.id;
  @override
  Future<List<Profile>> load(int page) =>
      ref.read(operationsRepositoryProvider).customers(text: text, page: page);
}

final broadcastsProvider = FutureProvider.autoDispose<List<Broadcast>>(
  (ref) => ref.watch(operationsRepositoryProvider).broadcasts(),
);
final broadcastPreviewProvider = FutureProvider.autoDispose
    .family<BroadcastPreview, ({BroadcastKind kind, Audience audience})>(
      (ref, about) => ref
          .watch(operationsRepositoryProvider)
          .previewBroadcast(about.kind, about.audience),
    );

final sentNotificationsProvider =
    AsyncNotifierProvider.autoDispose<
      SentNotificationsController,
      Paged<SentNotification>
    >(SentNotificationsController.new);

class SentNotificationsController extends PagedController<SentNotification> {
  @override
  int get pageSize => OperationsRepository.pageSize;
  @override
  String id(SentNotification item) => item.id;
  @override
  Future<List<SentNotification>> load(int page) =>
      ref.read(operationsRepositoryProvider).sentNotifications(page: page);
}

final reviewsProvider =
    AsyncNotifierProvider.autoDispose<ReviewsController, Paged<Review>>(
      ReviewsController.new,
    );

class ReviewsController extends PagedController<Review> {
  @override
  int get pageSize => OperationsRepository.pageSize;
  @override
  String id(Review item) => item.id;
  @override
  Future<List<Review>> load(int page) =>
      ref.read(operationsRepositoryProvider).reviews(page: page);
}

final latestCommentsProvider =
    AsyncNotifierProvider.autoDispose<
      LatestCommentsController,
      Paged<PanelComment>
    >(LatestCommentsController.new);

class LatestCommentsController extends PagedController<PanelComment> {
  @override
  int get pageSize => CommentRepository.pageSize;
  @override
  String id(PanelComment item) => item.id;
  @override
  Future<List<PanelComment>> load(int page) =>
      ref.read(commentRepositoryProvider).latest(page: page);
}

/// What was said about one booking or order.
final reviewOfProvider = FutureProvider.autoDispose
    .family<Review?, ({String? bookingId, String? orderId})>(
      (ref, of) => ref
          .watch(operationsRepositoryProvider)
          .reviewOf(bookingId: of.bookingId, orderId: of.orderId),
    );

final couponsProvider = FutureProvider<List<Coupon>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).coupons(),
);

typedef ProductSearch = ({String text, String? categoryId});

final panelProductsProvider = AsyncNotifierProvider.autoDispose
    .family<PanelProductsController, Paged<Product>, ProductSearch>(
      PanelProductsController.new,
    );

class PanelProductsController extends PagedController<Product> {
  PanelProductsController(this.search);

  final ProductSearch search;

  @override
  int get pageSize => PanelCatalogRepository.pageSize;
  @override
  String id(Product item) => item.id;
  @override
  Future<List<Product>> load(int page) => ref
      .read(panelCatalogRepositoryProvider)
      .products(text: search.text, categoryId: search.categoryId, page: page);
}

final customerProvider = FutureProvider.autoDispose.family<Profile?, String>(
  (ref, id) => ref.watch(operationsRepositoryProvider).customer(id),
);
final customerVehiclesProvider = FutureProvider.autoDispose
    .family<List<Vehicle>, String>(
      (ref, id) => ref.watch(operationsRepositoryProvider).vehiclesOf(id),
    );
final customerBookingsProvider = FutureProvider.autoDispose
    .family<List<Booking>, String>(
      (ref, id) => ref.watch(operationsRepositoryProvider).bookingsOf(id),
    );
final customerOrdersProvider = FutureProvider.autoDispose
    .family<List<Order>, String>(
      (ref, id) => ref.watch(operationsRepositoryProvider).ordersOf(id),
    );
final customerRecordsProvider = FutureProvider.autoDispose
    .family<List<ServiceRecord>, String>(
      (ref, id) => ref.watch(operationsRepositoryProvider).recordsOf(id),
    );
final customerLoyaltyProvider = FutureProvider.autoDispose
    .family<LoyaltyStatus, String>(
      (ref, id) => ref.watch(operationsRepositoryProvider).loyaltyOf(id),
    );
final resetRequestsProvider = FutureProvider.autoDispose<List<ResetRequest>>(
  (ref) => ref.watch(operationsRepositoryProvider).resetRequests(),
);

final panelServiceCategoriesProvider = FutureProvider<List<ServiceCategory>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).serviceCategories(),
);
final panelProductCategoriesProvider = FutureProvider<List<ProductCategory>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).productCategories(),
);
final panelServicesProvider = FutureProvider<List<CarService>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).services(),
);
final panelProductProvider = FutureProvider.autoDispose
    .family<Product?, String>(
      (ref, id) => ref.watch(panelCatalogRepositoryProvider).product(id),
    );
final panelOffersProvider = FutureProvider<List<Offer>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).offers(),
);
final inventoryProvider = FutureProvider<List<InventoryItem>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).inventory(),
);
final movementsProvider = FutureProvider.autoDispose
    .family<List<InventoryMovement>, String>(
      (ref, id) => ref.watch(panelCatalogRepositoryProvider).movements(id),
    );
final panelMakesProvider = FutureProvider.autoDispose<List<VehicleMake>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).makes(),
);
final panelModelsProvider = FutureProvider.autoDispose<List<VehicleModel>>(
  (ref) => ref.watch(panelCatalogRepositoryProvider).models(),
);

final bookingSettingsProvider = FutureProvider<BookingSettings>(
  (ref) => ref.watch(bookingRepositoryProvider).settings(),
);
final businessHoursProvider = FutureProvider<List<BusinessHours>>(
  (ref) => ref.watch(bookingRepositoryProvider).businessHours(),
);
final holidaysProvider = FutureProvider<List<Holiday>>(
  (ref) => ref.watch(centreRepositoryProvider).holidays(),
);
final deliverySettingsProvider = FutureProvider.autoDispose<DeliverySettings>(
  (ref) => ref.watch(centreRepositoryProvider).delivery(),
);
final panelGovernoratesProvider = FutureProvider.autoDispose<List<Governorate>>(
  (ref) => ref.watch(centreRepositoryProvider).governorates(),
);

/// What one person did, or everybody for null.
final auditProvider = AsyncNotifierProvider.autoDispose
    .family<AuditController, Paged<AuditEntry>, String?>(AuditController.new);

class AuditController extends PagedController<AuditEntry> {
  AuditController(this.actorId);

  final String? actorId;
  int? _last;

  @override
  int get pageSize => CentreRepository.pageSize;
  @override
  String id(AuditEntry item) => '${item.id}';
  @override
  Future<List<AuditEntry>> load(int page) async {
    final entries = await ref
        .read(centreRepositoryProvider)
        .audit(before: page == 0 ? null : _last, actorId: actorId);
    _last = entries.lastOrNull?.id ?? _last;
    return entries;
  }
}

/// What to load again when a table changes on the server.
final liveTables = <String, List<ProviderOrFamily>>{
  'bookings': [
    bookingsProvider,
    waitingBookingsProvider,
    bookingProvider,
    customerBookingsProvider,
    dashboardProvider,
  ],
  'orders': [
    ordersProvider,
    orderProvider,
    customerOrdersProvider,
    dashboardProvider,
    couponsProvider,
  ],
  'booking_extras': [
    bookingsProvider,
    waitingBookingsProvider,
    bookingProvider,
  ],
  'notifications': [alertsProvider],
  'comments': [latestCommentsProvider],
  'service_records': [customerRecordsProvider, dashboardProvider],
  'loyalty_accounts': [customerLoyaltyProvider],
  'loyalty_rewards': [customerLoyaltyProvider],
  'reviews': [reviewsProvider, reviewOfProvider],
  'products': [
    panelProductsProvider,
    panelProductProvider,
    inventoryProvider,
    dashboardProvider,
  ],
  'services': [panelServicesProvider],
  'banners': [panelOffersProvider],
  'password_reset_requests': [resetRequestsProvider, dashboardProvider],
};

/// Stock changes waiting for a connection or refused by the server.
final outboxProvider =
    NotifierProvider<OutboxController, List<PendingStockChange>>(
      OutboxController.new,
    );

class OutboxController extends Notifier<List<PendingStockChange>> {
  PanelCatalogRepository get _repository =>
      ref.read(panelCatalogRepositoryProvider);

  @override
  List<PendingStockChange> build() {
    // Sent as soon as any read shows that the server is back.
    final offline = ref.watch(offlineCacheProvider).offline;
    void changed() {
      if (!offline.value) send();
    }

    offline.addListener(changed);
    ref.onDispose(() => offline.removeListener(changed));
    final pending = _repository.pending();
    // Left from an earlier run of the app.
    if (pending.any((change) => change.refusal == null)) Future(send);
    return pending;
  }

  /// Returns whether the server applied it already.
  Future<bool> add(PendingStockChange change) async {
    try {
      return await _repository.changeStock(change);
    } finally {
      _reload();
    }
  }

  Future<void> send() async {
    if (!ref.mounted) return;
    await _repository.sendPending();
    if (ref.mounted) _reload();
  }

  Future<void> discard(PendingStockChange change) async {
    await _repository.discard(change);
    _reload();
  }

  void _reload() {
    state = _repository.pending();
    ref.invalidate(inventoryProvider);
  }
}
