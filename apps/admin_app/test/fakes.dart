import 'dart:async';
import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';

final ready = ConfigReady(
  AppConfig(
    environment: AppEnvironment.development,
    supabaseUrl: Uri.parse('http://localhost'),
    supabasePublishableKey: 'test',
    oneSignalAppId: null,
  ),
);

const oilChange = CarService(
  id: 'oil',
  categoryId: 'maintenance',
  nameAr: 'تبديل الدهن',
  nameEn: 'Oil change',
  price: 25000,
  durationMinutes: 30,
  countsForLoyalty: true,
);
const inspection = CarService(
  id: 'inspection',
  categoryId: 'maintenance',
  nameAr: 'فحص عام',
  price: 10000,
  priceIsStarting: true,
  durationMinutes: 60,
  isActive: false,
);
const filter = Product(
  id: 'filter',
  categoryId: 'filters',
  nameAr: 'فلتر هواء',
  nameEn: 'Air filter',
  price: 12000,
  isFeatured: true,
  specs: [ProductSpec(labelAr: 'النوع', valueAr: 'ورقي')],
  fits: [VehicleFit(makeId: 'toyota', yearFrom: 2015, yearTo: 2020)],
);
const toyota = VehicleMake(id: 'toyota', nameEn: 'Toyota', nameAr: 'تويوتا');
const corolla = VehicleModel(
  id: 'corolla',
  makeId: 'toyota',
  nameEn: 'Corolla',
  nameAr: 'كورولا',
);
const car = Vehicle(
  id: 'car',
  makeId: 'toyota',
  modelId: 'corolla',
  year: 2018,
  plateNumber: '12345 بغداد',
  make: toyota,
  model: corolla,
);
final ali = Profile(
  id: 'ali',
  userId: 'user',
  fullName: 'علي حسن',
  phone: '+9647701234567',
  createdAt: DateTime.utc(2026),
);
final walkIn = Profile(
  id: 'walkin',
  fullName: 'سعد كريم',
  phone: '+9647709999999',
  createdAt: DateTime.utc(2026),
);

/// The server's side of the tests: what it holds and what it was asked to do.
class FakeServer {
  String? userId = 'admin';
  // Lives as long as the test.
  // ignore: close_sinks
  final users = StreamController<String?>.broadcast();
  // ignore: close_sinks
  final changes = StreamController<String?>.broadcast();
  AdminAccess access = AdminAccess.granted;
  Booking booking = bookingWith(BookingStatus.pending);
  Order order = orderWith(OrderStatus.pendingConfirmation);
  bool offline = false;
  List<PendingStockChange> pending = [];

  /// Thrown by the next write.
  AppFailure? failure;
  final calls = <String, List<Object?>>{};
  StaffRights rights = const StaffRights(profileId: 'admin', isOwner: true);
  bool commentsEnabled = true;
  List<AccountSession> sessions = [
    for (final (id, device) in [
      ('now', 'Chrome · Windows'),
      ('old', 'Safari · iOS'),
    ])
      AccountSession(
        id: id,
        device: device,
        ip: '10.0.0.1',
        startedAt: DateTime.utc(2026, 3),
        lastSeenAt: DateTime.utc(2026, 3, 2),
        isCurrent: id == 'now',
      ),
  ];
  List<AppNotification> alerts = [alert('first')];

  void write(String name, List<Object?> arguments) {
    calls[name] = arguments;
    final failure = this.failure;
    this.failure = null;
    if (failure != null) throw failure;
  }
}

AppNotification alert(String id) => AppNotification(
  id: id,
  type: NotificationType.staffBooking,
  titleAr: 'حجز جديد',
  titleEn: 'New booking',
  bodyAr: 'علي حسن · $id',
  bodyEn: 'Ali Hasan · $id',
  entityId: 'booking',
  createdAt: DateTime.utc(2026, 3),
);

class FakeChanges implements ChangesRepository {
  FakeChanges(this.server);
  final FakeServer server;

  @override
  Stream<String?> watch(Iterable<String> tables) => server.changes.stream;
}

/// Records every write that has no answer. Reads are written out below.
abstract class Recorder {
  Recorder(this.server);

  final FakeServer server;

  @override
  dynamic noSuchMethod(Invocation invocation) => _record(
    '${invocation.memberName}'.split('"')[1],
    [...invocation.positionalArguments, ...invocation.namedArguments.values],
  );

  Future<void> _record(String name, List<Object?> arguments) async =>
      server.write(name, arguments);
}

class FakeAuth extends Fake implements AuthRepository {
  FakeAuth(this.server);
  final FakeServer server;

  @override
  String? get userId => server.userId;
  @override
  Stream<String?> watchUserId() => server.users.stream;

  @override
  Future<void> signIn(String phone, String password, {String? captcha}) async {
    server.write('signIn', [phone, password]);
    server
      ..userId = 'admin'
      ..users.add('admin');
  }

  @override
  Future<void> signOut() async => server
    ..userId = null
    ..users.add(null);
}

class FakeAdminAuth extends Recorder implements AdminAuthRepository {
  FakeAdminAuth(super.server);

  @override
  Future<AdminAccess> access() async => server.access;
  @override
  Future<StaffRights> rights() async => server.rights;
  @override
  Future<List<AppNotification>> alerts(String profileId) async => server.alerts;
  @override
  Future<void> markAlertsRead(String profileId) async {
    server
      ..write('markAlertsRead', [profileId])
      ..alerts = [
        for (final alert in server.alerts)
          alert.copyWith(readAt: DateTime.utc(2026, 4)),
      ];
  }

  @override
  Future<List<AccountSession>> sessions() async => server.sessions;
  @override
  Future<void> endSessions([String? id]) async {
    server
      ..write('endSessions', [id])
      ..sessions = [
        for (final session in server.sessions)
          if (session.isCurrent || (id != null && session.id != id)) session,
      ];
  }

  @override
  Future<List<StaffMember>> staff() async => [
    const StaffMember(
      userId: 'admin',
      fullName: 'المالك',
      phone: '+9647700000000',
      isOwner: true,
    ),
    StaffMember(
      userId: 'worker',
      fullName: 'حسين',
      phone: '+9647711111111',
      permissions: const [StaffArea.bookings, StaffArea.orders],
      lastSeenAt: DateTime.utc(2026, 3),
    ),
  ];

  @override
  Future<Enrolment> enrol() async => const Enrolment(
    factorId: 'factor',
    uri: 'otpauth://totp/AL-HATAP:a?secret=ABCDEF&issuer=AL-HATAP',
    secret: 'ABCDEF',
  );

  @override
  Future<void> verify(String code, {String? factorId}) async {
    server.write('verify', [code, factorId]);
    server.access = AdminAccess.granted;
  }
}

class FakeCatalog extends Fake implements CatalogRepository {
  FakeCatalog(this.server);
  final FakeServer server;

  @override
  String avatarUrl(String path) => 'http://localhost/$path';
  @override
  Future<List<CustomerLevel>> levels() async => const [
    CustomerLevel(id: LevelId.silver, minVisits: 3, perksAr: 'فحص مجاني'),
    CustomerLevel(id: LevelId.gold, minVisits: 8),
    CustomerLevel(id: LevelId.diamond, minVisits: 15),
  ];
  @override
  String imageUrl(String path) => 'http://localhost/$path';
  @override
  Future<List<VehicleMake>> vehicleMakes() async => const [toyota];
  @override
  Future<List<VehicleModel>> vehicleModels() async => const [corolla];
  @override
  Future<CentreInfo> centre() async => CentreInfo(
    whatsappPhone: '+9647800000000',
    addressAr: 'بغداد',
    latitude: 33.3,
    longitude: 44.3,
    loyaltyRequiredCount: 9,
    deliveryRetentionDays: 7,
    aboutAr: 'مركز في بغداد',
    referralAmount: 5000,
    commentsEnabled: server.commentsEnabled,
  );
}

class FakeBookings extends Recorder implements BookingRepository {
  FakeBookings(super.server);

  @override
  Future<List<DateTime>> rescheduleSlots(String id, DateTime day) async => [
    DateTime.utc(day.year, day.month, day.day, 11),
  ];
  @override
  Future<BookingSettings> settings() async => const BookingSettings(
    capacity: 2,
    maxActivePerCustomer: 3,
    slotIntervalMinutes: 30,
    minNoticeMinutes: 60,
    maxDaysAhead: 14,
    cancelCutoffMinutes: 120,
  );
  @override
  Future<List<BusinessHours>> businessHours() async => const [
    BusinessHours(
      id: 'h',
      weekday: 0,
      opensAt: '08:00:00',
      closesAt: '18:00:00',
    ),
  ];
}

class FakePanelCatalog extends Recorder implements PanelCatalogRepository {
  FakePanelCatalog(super.server);

  @override
  Future<List<ServiceCategory>> serviceCategories() async => const [
    ServiceCategory(id: 'maintenance', code: 'maintenance', nameAr: 'الصيانة'),
  ];
  @override
  Future<List<ProductCategory>> productCategories() async => const [
    ProductCategory(id: 'filters', nameAr: 'فلاتر', nameEn: 'Filters'),
  ];
  @override
  Future<List<CarService>> services() async => const [oilChange, inspection];
  @override
  Future<String> saveService(CarService service, {required bool isNew}) async {
    server.write('saveService', [service, isNew]);
    return service.id;
  }

  @override
  Future<List<Product>> products({
    String text = '',
    String? categoryId,
    int page = 0,
  }) async => [if (filter.nameAr.contains(text)) filter];
  @override
  Future<Product?> product(String id) async => id == filter.id ? filter : null;
  @override
  Future<String> saveProduct(Product product, {required bool isNew}) async {
    server.write('saveProduct', [product, isNew]);
    return product.id;
  }

  @override
  Future<List<Offer>> offers() async => [
    Offer(
      id: 'offer',
      titleAr: 'خصم الشتاء',
      imagePath: 'x',
      startsAt: DateTime.utc(2026),
      endsAt: DateTime.utc(2026, 2),
      serviceId: 'oil',
    ),
  ];
  @override
  Future<List<Coupon>> coupons() async => [
    Coupon(
      id: 'coupon',
      code: 'WINTER10',
      percent: 10,
      startsAt: DateTime.utc(2026),
      maxUses: 50,
      uses: 7,
    ),
  ];
  @override
  Future<List<InventoryItem>> inventory() async => const [
    InventoryItem(
      productId: 'filter',
      quantity: 3,
      lowStockThreshold: 5,
      product: filter,
    ),
  ];
  @override
  Future<List<InventoryMovement>> movements(String productId) async => [
    InventoryMovement(
      id: 1,
      delta: -2,
      quantityAfter: 3,
      reason: StockReason.adjustment,
      note: 'تالف',
      createdAt: DateTime.utc(2026, 3),
    ),
  ];
  @override
  List<PendingStockChange> pending() => server.pending;
  @override
  Future<bool> changeStock(PendingStockChange change) async {
    if (server.offline) {
      server.pending = [...server.pending, change];
      return false;
    }
    server.write('changeStock', [change]);
    return true;
  }

  @override
  Future<void> sendPending() async {
    if (server.offline) return;
    server
      ..write('sendPending', [...server.pending])
      ..pending = [];
  }

  @override
  Future<List<VehicleMake>> makes() async => const [toyota];
  @override
  Future<List<VehicleModel>> models() async => const [corolla];
}

class FakeOperations extends Recorder implements OperationsRepository {
  FakeOperations(super.server);

  static final _review = Review(
    id: 'review',
    bookingId: 'booking',
    rating: 4,
    comment: 'خدمة سريعة',
    createdAt: DateTime.utc(2026, 3),
    customer: ali,
  );

  @override
  Future<List<Review>> reviews({int page = 0}) async => [_review];
  @override
  Future<Review?> reviewOf({String? bookingId, String? orderId}) async =>
      bookingId == null ? null : _review;

  @override
  Future<List<Booking>> bookings(DateTime from, DateTime to) async => [
    if (!server.booking.startsAt.isBefore(from) &&
        server.booking.startsAt.isBefore(to))
      server.booking,
  ];
  @override
  Future<List<Booking>> waitingBookings() async => [
    if (server.booking.status == BookingStatus.pending) server.booking,
  ];
  @override
  Future<Booking?> booking(String id) async =>
      id == server.booking.id ? server.booking : null;
  @override
  Future<List<Booking>> bookingsOf(String profileId) async => [server.booking];
  @override
  Future<void> setBookingStatus(
    String id,
    BookingStatus status, {
    String? note,
  }) async {
    server.write('setBookingStatus', [status, note]);
    server.booking = server.booking.copyWith(status: status);
  }

  @override
  Future<List<Order>> orders(
    List<OrderStatus> statuses, {
    int page = 0,
  }) async => [
    if (statuses.isEmpty || statuses.contains(server.order.status))
      server.order,
  ];
  @override
  Future<Order?> order(String id) async =>
      id == server.order.id ? server.order : null;
  @override
  Future<List<Order>> ordersOf(String profileId) async => [server.order];
  @override
  Future<void> setOrderStatus(
    String id,
    OrderStatus status, {
    String? reason,
  }) async {
    server.write('setOrderStatus', [status, reason]);
    server.order = server.order.copyWith(status: status);
  }

  @override
  Future<List<Profile>> customers({String text = '', int page = 0}) async => [
    for (final customer in [ali, walkIn])
      if (customer.fullName!.contains(text)) customer,
  ];
  @override
  Future<Profile?> customer(String id) async =>
      [ali, walkIn].where((c) => c.id == id).firstOrNull;
  @override
  Future<List<Vehicle>> vehiclesOf(String profileId) async => const [car];
  @override
  Future<List<ServiceRecord>> recordsOf(String profileId) async => [
    ServiceRecord(
      id: 'record',
      nameAr: 'تبديل الدهن',
      amountPaid: 25000,
      performedAt: DateTime.utc(2026, 3, 1, 9),
      vehicle: car,
    ),
  ];
  @override
  Future<LoyaltyStatus> loyaltyOf(String profileId) async =>
      const LoyaltyStatus(punches: 4, target: 9);
  @override
  Future<String> createCustomer({
    required String name,
    required String phone,
    bool allowExisting = false,
  }) async {
    server.write('createCustomer', [name, phone, allowExisting]);
    return walkIn.id;
  }

  @override
  Future<List<SentNotification>> sentNotifications({int page = 0}) async => [
    SentNotification(
      id: 'sent',
      type: NotificationType.order,
      titleAr: 'تحديث الطلب',
      titleEn: 'Order update',
      bodyAr: 'طلبك رقم 5001: جاهز للاستلام.',
      bodyEn: 'Your order 5001 is ready.',
      createdAt: DateTime.utc(2026, 3),
      customer: ali,
      attempts: const [
        PushAttempt(
          attempt: 1,
          status: PushState.failed,
          errorCode: 'not_subscribed',
        ),
      ],
    ),
  ];
  @override
  Future<IssuedCode> invite(String profileId) async => _code('INVITE12');
  @override
  Future<List<ResetRequest>> resetRequests() async => [
    ResetRequest(
      id: 'reset',
      phone: ali.phone!,
      status: ResetStatus.pending,
      createdAt: DateTime.utc(2026, 3),
    ),
  ];
  @override
  Future<IssuedCode> issueReset(String requestId) async => _code('RESET123');

  @override
  Future<List<Broadcast>> broadcasts() async => [
    for (final (kind, audience) in [
      (BroadcastKind.greeting, const Audience(to: AudienceGroup.all)),
      (
        BroadcastKind.product,
        const Audience(to: AudienceGroup.make, makeId: 'toyota'),
      ),
      (
        BroadcastKind.service,
        const Audience(to: AudienceGroup.level, level: LevelId.gold),
      ),
      (BroadcastKind.offer, const Audience(to: AudienceGroup.away, days: 90)),
      (
        BroadcastKind.greeting,
        const Audience(to: AudienceGroup.people, ids: ['ali']),
      ),
    ])
      Broadcast(
        id: '${kind.name}-${audience.to.name}',
        kind: kind,
        title: 'جمعة مباركة',
        body: 'مركز الحطاب يتمنى لكم جمعة طيبة.',
        audience: audience,
        recipients: 12,
        readCount: 5,
        createdAt: DateTime.utc(2026, 3),
      ),
  ];
  @override
  Future<BroadcastPreview> previewBroadcast(
    BroadcastKind kind,
    Audience audience,
  ) async => kind == BroadcastKind.greeting
      ? const BroadcastPreview(count: 12, notAgreed: 0)
      : const BroadcastPreview(count: 8, notAgreed: 4);
  @override
  Future<int> sendBroadcast({
    required String requestId,
    required BroadcastKind kind,
    required String title,
    required String body,
    required Audience audience,
    String? entityId,
  }) async {
    server.write('sendBroadcast', [kind, title, body, audience, entityId]);
    return 12;
  }

  static IssuedCode _code(String code) =>
      IssuedCode(code: code, phone: ali.phone!, expiresAt: DateTime.utc(2099));
}

class FakeComments extends Recorder implements CommentRepository {
  FakeComments(super.server);

  @override
  Future<List<PanelComment>> latest({int page = 0}) async => [
    PanelComment(
      id: 'answer',
      parentId: 'first',
      productId: 'filter',
      byStaff: true,
      body: 'شكرًا لك',
      createdAt: DateTime.utc(2026, 3, 2),
      subject: const CommentSubject(nameAr: 'فلتر هواء'),
    ),
    PanelComment(
      id: 'first',
      productId: 'filter',
      body: 'هل يناسب كورولا؟',
      createdAt: DateTime.utc(2026, 3),
      customer: ali,
      subject: const CommentSubject(nameAr: 'فلتر هواء'),
    ),
  ];

  @override
  Future<void> setOpen({required bool open, CommentTarget? target}) async {
    server.write('setOpen', [open, target?.productId]);
    if (target == null) server.commentsEnabled = open;
  }

  @override
  Future<void> add(
    CommentTarget target,
    String body, {
    String? parentId,
  }) async => server.write('comment', [target.productId, body, parentId]);
}

class FakeCentre extends Recorder implements CentreRepository {
  FakeCentre(super.server);

  @override
  Future<DeliverySettings> delivery() async =>
      const DeliverySettings(isEnabled: true, defaultFee: 5000);
  @override
  Future<List<Governorate>> governorates() async => const [
    Governorate(id: 'baghdad', nameAr: 'بغداد', nameEn: 'Baghdad'),
  ];
  @override
  Future<List<Holiday>> holidays() async => [
    Holiday(
      id: 'eid',
      startsOn: DateTime(2099),
      endsOn: DateTime(2099, 1, 3),
      nameAr: 'العيد',
    ),
  ];
  @override
  Future<Dashboard> dashboard(DateTime from, DateTime to) async =>
      const Dashboard(
        revenue: Revenue(
          products: 24000,
          delivery: 5000,
          services: 25000,
          total: 54000,
        ),
        ordersByStatus: {'completed': 2, 'pending_confirmation': 1},
        bookingsByStatus: {'pending': 1},
        newCustomers: 1,
        totalCustomers: 2,
        ordersWaiting: 1,
        bookingsWaiting: 1,
        passwordRequestsWaiting: 1,
        lowStockProducts: 1,
      );
  @override
  Future<List<DailyReport>> daily(DateTime from, DateTime to) async => [
    DailyReport(
      day: from,
      ordersCompleted: 2,
      productsRevenue: 24000,
      deliveryRevenue: 5000,
      servicesCompleted: 1,
      servicesRevenue: 25000,
    ),
  ];
  @override
  Future<List<TopItem>> topProducts(DateTime from, DateTime to) async => const [
    TopItem(nameAr: 'فلتر هواء', count: 2, revenue: 24000),
  ];
  @override
  Future<List<TopItem>> topServices(DateTime from, DateTime to) async => const [
    TopItem(nameAr: 'تبديل الدهن', count: 1, revenue: 25000),
  ];
  @override
  Future<List<AuditEntry>> audit({int? before, String? actorId}) async => [
    AuditEntry(
      id: 1,
      actorName: 'علي حسن',
      label: 'فلتر هواء',
      changes: const {
        'price': [10000, 12000],
        'is_active': [false, true],
      },
      action: 'update',
      entityType: 'products',
      createdAt: DateTime.utc(2026, 3),
    ),
  ];
}

class FakeDevice extends Fake implements DeviceServices {
  final opened = <Uri>[];
  final shared = <String, Uint8List>{};

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return true;
  }

  @override
  Future<void> shareFile(String name, String mimeType, Uint8List bytes) async =>
      shared[name] = bytes;
}

Booking bookingWith(BookingStatus status, {bool useReward = false}) {
  // Noon today in Baghdad, so that it shows on the calendar.
  final now = DateTime.now().toUtc().add(const Duration(hours: 3));
  final startsAt = DateTime.utc(now.year, now.month, now.day, 9);
  return Booking(
    id: 'booking',
    bookingNumber: 1001,
    startsAt: startsAt,
    endsAt: startsAt.add(const Duration(minutes: 30)),
    status: status,
    useReward: useReward,
    vehicle: car,
    customer: ali,
    customerNote: 'الصوت من الأمام',
    extras: [
      if (status == BookingStatus.inProgress)
        BookingExtra(
          id: 'extra',
          name: 'تبديل فلتر المكيف',
          price: 15000,
          status: ExtraStatus.waiting,
          createdAt: DateTime.utc(2026, 3),
        ),
    ],
    services: const [
      BookedService(
        id: 'line',
        serviceId: 'oil',
        nameAr: 'تبديل الدهن',
        price: 25000,
        durationMinutes: 30,
        countsForLoyalty: true,
      ),
      BookedService(
        id: 'line2',
        serviceId: 'inspection',
        nameAr: 'فحص عام',
        price: 10000,
        durationMinutes: 60,
      ),
    ],
    history: [BookingEvent(status: status, createdAt: DateTime.utc(2026, 3))],
  );
}

Order orderWith(OrderStatus status) => Order(
  id: 'order',
  orderNumber: 5001,
  profileId: 'ali',
  customerName: 'علي حسن',
  customerPhone: '+9647701234567',
  fulfillment: FulfillmentMethod.delivery,
  status: status,
  subtotal: 24000,
  deliveryFee: 5000,
  total: 29000,
  createdAt: DateTime.utc(2026, 3),
  delivery: const OrderDelivery(
    latitude: 33.3,
    longitude: 44.3,
    notes: 'قرب الجامع',
    governorate: Governorate(id: 'baghdad', nameAr: 'بغداد', nameEn: 'Baghdad'),
  ),
  items: const [
    OrderItem(
      id: 'item',
      productId: 'filter',
      nameAr: 'فلتر هواء',
      unitPrice: 12000,
      quantity: 2,
      lineTotal: 24000,
    ),
  ],
  history: [OrderEvent(status: status, createdAt: DateTime.utc(2026, 3))],
);
